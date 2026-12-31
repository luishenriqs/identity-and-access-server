package config

import (
	"errors"
	"fmt"
	"os"
	"path/filepath"
	"strings"
)

const (
	fileSelector   = "IAS_CONFIG_FILE"
	overridePrefix = "IAS_CFG__"
)

// Load reads and structurally validates configuration using the process environment.
// Secret references are returned as opaque strings.
func Load() (Config, error) {
	return load(os.Environ())
}

func load(env []string) (Config, error) {
	path, err := selectedPath(env)
	if err != nil {
		return Config{}, err
	}
	data, err := os.ReadFile(path)
	if err != nil {
		return Config{}, errors.New("cannot read configuration file selected by IAS_CONFIG_FILE")
	}

	var config Config
	properties := catalog(&config)
	if err := readFile(data, properties); err != nil {
		return Config{}, err
	}
	if config.SchemaVersion.Value != "1" {
		return Config{}, errors.New("configuration file requires schema_version with value 1")
	}
	for _, p := range properties {
		if p.setDefault != nil {
			p.setDefault()
		}
	}
	if err := applyOverrides(env, properties); err != nil {
		return Config{}, err
	}
	return config, nil
}

func selectedPath(env []string) (string, error) {
	var path string
	found := false
	for _, entry := range env {
		name, value, _ := strings.Cut(entry, "=")
		if name != fileSelector {
			continue
		}
		if found {
			return "", errors.New("multiple IAS_CONFIG_FILE selectors")
		}
		path, found = value, true
	}
	if !filepath.IsAbs(path) {
		return "", errors.New("IAS_CONFIG_FILE requires an absolute path")
	}
	return path, nil
}

func overrideName(path string) string {
	return overridePrefix + strings.ToUpper(strings.ReplaceAll(path, ".", "__"))
}

func applyOverrides(env []string, properties []property) error {
	allowed := make(map[string]struct{})
	for _, p := range properties {
		if p.overridable {
			allowed[overrideName(p.path)] = struct{}{}
		}
	}
	values := make(map[string]string)
	for _, entry := range env {
		name, value, _ := strings.Cut(entry, "=")
		if len(name) < len(overridePrefix) || !strings.EqualFold(name[:len(overridePrefix)], overridePrefix) {
			continue
		}
		if _, ok := allowed[name]; !ok {
			return errors.New("configuration override name is outside the allowlist")
		}
		if _, exists := values[name]; exists {
			return errors.New("duplicate configuration override")
		}
		values[name] = value
	}
	for _, p := range properties {
		value, present := values[overrideName(p.path)]
		if !present {
			continue
		}
		decoder, err := strictDecoder([]byte(value))
		if err == nil {
			err = p.read(decoder, Override)
			if err == nil {
				err = requireEnd(decoder)
			}
		}
		if err != nil {
			return fmt.Errorf("invalid override for %s: %w", p.path, err)
		}
	}
	return nil
}
