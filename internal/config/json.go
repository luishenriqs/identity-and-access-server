package config

import (
	"bytes"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"strconv"
	"strings"
	"unicode/utf8"
)

func readFile(data []byte, properties []property) error {
	decoder, err := strictDecoder(data)
	if err != nil {
		return err
	}

	leaves := make(map[string]property, len(properties))
	objects := make(map[string]bool)
	for _, p := range properties {
		leaves[p.path] = p
		parent := p.path
		for {
			index := strings.LastIndexByte(parent, '.')
			if index < 0 {
				break
			}
			parent = parent[:index]
			objects[parent] = true
		}
	}
	if err := readObject(decoder, "", leaves, objects); err != nil {
		return err
	}
	return requireEnd(decoder)
}

func readObject(decoder *json.Decoder, prefix string, leaves map[string]property, objects map[string]bool) error {
	if token, err := decoder.Token(); err != nil || token != json.Delim('{') {
		return errors.New("expected a JSON object")
	}
	seen := make(map[string]bool)
	for decoder.More() {
		token, err := decoder.Token()
		key, ok := token.(string)
		if err != nil || !ok {
			return errors.New("invalid JSON property name")
		}
		if seen[key] {
			return errors.New("duplicate JSON property")
		}
		seen[key] = true
		if strings.ContainsRune(key, '.') {
			return errors.New("unknown JSON property")
		}
		path := prefix + key
		if p, ok := leaves[path]; ok {
			if err := p.read(decoder, File); err != nil {
				return fmt.Errorf("invalid configuration property %s: %w", p.path, err)
			}
		} else if objects[path] {
			if err := readObject(decoder, path+".", leaves, objects); err != nil {
				return err
			}
		} else {
			return errors.New("unknown JSON property")
		}
	}
	if token, err := decoder.Token(); err != nil || token != json.Delim('}') {
		return errors.New("invalid end of JSON object")
	}
	return nil
}

func readValue(decoder *json.Decoder, destination any) error {
	token, err := decoder.Token()
	if err != nil {
		return errors.New("invalid JSON value")
	}
	switch value := destination.(type) {
	case *string:
		if text, ok := token.(string); ok {
			*value = text
			return nil
		}
		return errors.New("expected a JSON string")
	case *int64:
		number, ok := token.(json.Number)
		if ok {
			// The decoder checks JSON number syntax. ParseInt also excludes
			// fractions, exponents and values outside the int64 range.
			if integer, err := strconv.ParseInt(number.String(), 10, 64); err == nil {
				*value = integer
				return nil
			}
		}
		return errors.New("expected a decimal integer representable as int64")
	case *[]string:
		if token != json.Delim('[') {
			return errors.New("expected a JSON array of strings")
		}
		items := []string{}
		for decoder.More() {
			token, err := decoder.Token()
			item, ok := token.(string)
			if err != nil || !ok {
				return errors.New("expected a JSON string array element")
			}
			items = append(items, item)
		}
		if token, err := decoder.Token(); err != nil || token != json.Delim(']') {
			return errors.New("invalid end of JSON array")
		}
		*value = items
		return nil
	default:
		return errors.New("unsupported configuration property type")
	}
}

func requireEnd(decoder *json.Decoder) error {
	if _, err := decoder.Token(); err != io.EOF {
		return errors.New("invalid or excess content after JSON value")
	}
	return nil
}

func strictDecoder(data []byte) (*json.Decoder, error) {
	if !utf8.Valid(data) {
		return nil, errors.New("configuration JSON is not valid UTF-8")
	}
	if !validUnicodeEscapes(data) {
		return nil, errors.New("invalid JSON Unicode escape")
	}
	decoder := json.NewDecoder(bytes.NewReader(data))
	decoder.UseNumber()
	return decoder, nil
}

// encoding/json replaces unpaired UTF-16 surrogates with U+FFFD. Check
// those escapes separately so accepted strings retain their supplied value.
func validUnicodeEscapes(data []byte) bool {
	for i := 0; i < len(data); i++ {
		if data[i] != '\\' {
			continue
		}
		i++
		if i == len(data) {
			return false
		}
		if data[i] != 'u' {
			continue
		}
		if i+5 > len(data) {
			return false
		}
		code, err := strconv.ParseUint(string(data[i+1:i+5]), 16, 16)
		if err != nil || code >= 0xdc00 && code <= 0xdfff {
			return false
		}
		i += 4
		if code >= 0xd800 && code <= 0xdbff {
			if i+7 > len(data) || data[i+1] != '\\' || data[i+2] != 'u' {
				return false
			}
			low, err := strconv.ParseUint(string(data[i+3:i+7]), 16, 16)
			if err != nil || low < 0xdc00 || low > 0xdfff {
				return false
			}
			i += 6
		}
	}
	return true
}
