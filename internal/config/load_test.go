package config

import (
	"os"
	"path/filepath"
	"reflect"
	"strings"
	"testing"
)

const minimal = `{"schema_version":"1"}`

const serveExample = `{
	"schema_version": "1",
	"instance": {"name":"app-exemplo","configuration_revision":"config-2026-09-26-01"},
	"database": {"connection_ref":"env:IAS_DATABASE_V1","max_connections":10},
	"http": {"listen_address":"127.0.0.1:8080","transport":"trusted_proxy"},
	"tokens": {
		"issuer":"https://ias.example.test",
		"normal_audience":"api-exemplo",
		"administrative_audience":"ias-admin-exemplo"
	},
	"web": {"allowed_origins":["https://app.example.test"]},
	"proxy": {"trusted_cidrs":["127.0.0.1/32"],"header":"forwarded"},
	"password": {"blocklist_file":"/etc/ias/password-blocklist-v1.txt"},
	"secrets": {
		"rate_limit_hmac_ref":"env:IAS_ABUSE_HMAC_V1",
		"idempotency_hmac_ref":"env:IAS_IDEMPOTENCY_HMAC_V1",
		"service_credential_hmac_ref":"env:IAS_SERVICE_HMAC_V1"
	}
}`

func writeConfig(t *testing.T, input string) string {
	t.Helper()
	path := filepath.Join(t.TempDir(), "config.json")
	if err := os.WriteFile(path, []byte(input), 0600); err != nil {
		t.Fatal(err)
	}
	return path
}

func fromFile(t *testing.T, input string, overrides ...string) (Config, error) {
	t.Helper()
	return load(append([]string{"IAS_CONFIG_FILE=" + writeConfig(t, input)}, overrides...))
}

func requireField[T string | int64 | []string](t *testing.T, field Field[T], origin Origin, value T) {
	t.Helper()
	if field.Origin != origin || !reflect.DeepEqual(field.Value, value) {
		t.Errorf("unexpected configuration field: origin %q, want %q; value matches: %v",
			field.Origin, origin, reflect.DeepEqual(field.Value, value))
	}
}

func TestLoadUsesProcessEnvironment(t *testing.T) {
	// Keep the test independent of overrides inherited by the test process.
	for _, entry := range os.Environ() {
		name, _, _ := strings.Cut(entry, "=")
		if !strings.HasPrefix(strings.ToUpper(name), "IAS_CFG__") {
			continue
		}
		t.Setenv(name, "")
		if err := os.Unsetenv(name); err != nil {
			t.Fatal("could not isolate the test environment")
		}
	}

	path := writeConfig(t, `{"schema_version":"1","instance":{"name":"load-test"}}`)
	t.Setenv("IAS_CONFIG_FILE", path)

	c, err := Load()
	if err != nil {
		t.Fatal(err)
	}
	requireField(t, c.SchemaVersion, File, "1")
	requireField(t, c.Instance.Name, File, "load-test")
	requireField(t, c.HTTP.MaxHeaderBytes, Default, 32768)
}

func TestP01SchemaAndDefaults(t *testing.T) {
	c, err := fromFile(t, serveExample, "IAS_DATABASE_V1=unused fixture")
	if err != nil {
		t.Fatal(err)
	}
	requireField(t, c.SchemaVersion, File, "1")
	requireField(t, c.Database.ConnectionRef, File, "env:IAS_DATABASE_V1")
	requireField(t, c.Secrets.RateLimitHMACRef, File, "env:IAS_ABUSE_HMAC_V1")
	requireField(t, c.Password.BlocklistFile, File, "/etc/ias/password-blocklist-v1.txt")
	requireField(t, c.HTTP.MaxHeaderBytes, Default, 32768)
	requireField(t, c.Tokens.HumanTTLSeconds, Default, 600)
	requireField(t, c.Tokens.ServiceTTLSeconds, Default, 300)
	requireField(t, c.Sessions.Normal.IdleTimeoutSeconds, Default, 2592000)
	requireField(t, c.Sessions.Normal.AbsoluteTimeoutSeconds, Default, 7776000)
	requireField(t, c.Sessions.Administrative.IdleTimeoutSeconds, Default, 43200)
	requireField(t, c.Sessions.Administrative.AbsoluteTimeoutSeconds, Default, 604800)
	requireField(t, c.Password.Argon2MemoryKiB, Default, 19456)
	requireField(t, c.Password.Argon2Iterations, Default, 2)
	requireField(t, c.Password.Argon2Parallelism, Default, 1)
	requireField(t, c.Secrets.IdempotencyPreviousHMACRefs, Default, []string{})

	omitted, err := fromFile(t, minimal)
	if err != nil {
		t.Fatal(err)
	}
	requireField(t, omitted.Proxy.TrustedCIDRs, Default, []string{})
	requireField(t, omitted.Proxy.Header, Default, "none")

	var model Config
	properties := catalog(&model)
	defaults, overrides := 0, 0
	for _, p := range properties {
		if p.setDefault != nil {
			defaults++
		}
		if p.overridable {
			overrides++
		}
	}
	if len(properties) != 31 || defaults != 13 || overrides != 20 {
		t.Fatalf("catalog counts: %d leaves, %d defaults, %d overrides", len(properties), defaults, overrides)
	}
}

func TestP02FileValuesIncludingZeroValues(t *testing.T) {
	c, err := fromFile(t, `{
		"schema_version":"1", "http":{"max_header_bytes":0},
		"proxy":{"header":"", "trusted_cidrs":[]},
		"password":{"pepper_ref":"file:/missing/path"}
	}`)
	if err != nil {
		t.Fatal(err)
	}
	requireField(t, c.HTTP.MaxHeaderBytes, File, 0)
	requireField(t, c.Proxy.Header, File, "")
	requireField(t, c.Proxy.TrustedCIDRs, File, []string{})
	requireField(t, c.Password.PepperRef, File, "file:/missing/path")
}

func TestP03AllOverrides(t *testing.T) {
	c, err := fromFile(t, serveExample,
		`IAS_CFG__DATABASE__CONNECTION_REF="env:OTHER_DSN"`,
		`IAS_CFG__DATABASE__MAX_CONNECTIONS=112`,
		`IAS_CFG__HTTP__LISTEN_ADDRESS="127.0.0.1:9090"`,
		`IAS_CFG__HTTP__MAX_HEADER_BYTES=40000`,
		`IAS_CFG__HTTP__TLS_CERTIFICATE_FILE="/example/cert"`,
		`IAS_CFG__HTTP__TLS_PRIVATE_KEY_REF="file:/example/key"`,
		`IAS_CFG__TOKENS__HUMAN_TTL_SECONDS=750`,
		`IAS_CFG__TOKENS__SERVICE_TTL_SECONDS=401`,
		`IAS_CFG__SESSIONS__NORMAL__IDLE_TIMEOUT_SECONDS=90101`,
		`IAS_CFG__SESSIONS__NORMAL__ABSOLUTE_TIMEOUT_SECONDS=801010`,
		`IAS_CFG__SESSIONS__ADMINISTRATIVE__IDLE_TIMEOUT_SECONDS=2020`,
		`IAS_CFG__SESSIONS__ADMINISTRATIVE__ABSOLUTE_TIMEOUT_SECONDS=4040`,
		`IAS_CFG__WEB__ALLOWED_ORIGINS=["https://other.example.test"]`,
		`IAS_CFG__PROXY__TRUSTED_CIDRS=["192.0.2.1/32"]`,
		`IAS_CFG__PROXY__HEADER="x-forwarded-for"`,
		`IAS_CFG__PASSWORD__BLOCKLIST_FILE="/example/list"`,
		`IAS_CFG__SECRETS__RATE_LIMIT_HMAC_REF="env:OTHER_RATE"`,
		`IAS_CFG__SECRETS__IDEMPOTENCY_HMAC_REF="env:OTHER_IDEMPOTENCY"`,
		`IAS_CFG__SECRETS__IDEMPOTENCY_PREVIOUS_HMAC_REFS=["env:PREVIOUS"]`,
		`IAS_CFG__SECRETS__SERVICE_CREDENTIAL_HMAC_REF="env:OTHER_SERVICE"`,
	)
	if err != nil {
		t.Fatal(err)
	}
	requireField(t, c.Database.ConnectionRef, Override, "env:OTHER_DSN")
	requireField(t, c.Database.MaxConnections, Override, 112)
	requireField(t, c.HTTP.ListenAddress, Override, "127.0.0.1:9090")
	requireField(t, c.HTTP.MaxHeaderBytes, Override, 40000)
	requireField(t, c.HTTP.TLSCertificateFile, Override, "/example/cert")
	requireField(t, c.HTTP.TLSPrivateKeyRef, Override, "file:/example/key")
	requireField(t, c.Tokens.HumanTTLSeconds, Override, 750)
	requireField(t, c.Tokens.ServiceTTLSeconds, Override, 401)
	requireField(t, c.Sessions.Normal.IdleTimeoutSeconds, Override, 90101)
	requireField(t, c.Sessions.Normal.AbsoluteTimeoutSeconds, Override, 801010)
	requireField(t, c.Sessions.Administrative.IdleTimeoutSeconds, Override, 2020)
	requireField(t, c.Sessions.Administrative.AbsoluteTimeoutSeconds, Override, 4040)
	requireField(t, c.Web.AllowedOrigins, Override, []string{"https://other.example.test"})
	requireField(t, c.Proxy.TrustedCIDRs, Override, []string{"192.0.2.1/32"})
	requireField(t, c.Proxy.Header, Override, "x-forwarded-for")
	requireField(t, c.Password.BlocklistFile, Override, "/example/list")
	requireField(t, c.Secrets.RateLimitHMACRef, Override, "env:OTHER_RATE")
	requireField(t, c.Secrets.IdempotencyHMACRef, Override, "env:OTHER_IDEMPOTENCY")
	requireField(t, c.Secrets.IdempotencyPreviousHMACRefs, Override, []string{"env:PREVIOUS"})
	requireField(t, c.Secrets.ServiceCredentialHMACRef, Override, "env:OTHER_SERVICE")
}

func TestP04OverrideReplacesWholeArrayAndSuppliesOmittedField(t *testing.T) {
	c, err := fromFile(t, `{"schema_version":"1","web":{"allowed_origins":["first","second"]}}`,
		`IAS_CFG__WEB__ALLOWED_ORIGINS=[]`,
		`IAS_CFG__DATABASE__MAX_CONNECTIONS=11`)
	if err != nil {
		t.Fatal(err)
	}
	requireField(t, c.Web.AllowedOrigins, Override, []string{})
	requireField(t, c.Database.MaxConnections, Override, 11)
}

func TestP05OmissionsAndDeterministicProvenance(t *testing.T) {
	input := `{"schema_version":"1","sessions":{"normal":{}},"instance":{},"web":{},"tokens":{},"password":{}}`
	env := []string{"IAS_CONFIG_FILE=" + writeConfig(t, input), "IAS_CFG__HTTP__MAX_HEADER_BYTES=40500"}
	want, err := load(env)
	if err != nil {
		t.Fatal(err)
	}
	requireField(t, want.SchemaVersion, File, "1")
	requireField(t, want.Instance.Name, None, "")
	requireField(t, want.Instance.ConfigurationRevision, None, "")
	requireField(t, want.Tokens.Issuer, None, "")
	requireField(t, want.Database.MaxConnections, None, 0)
	requireField(t, want.Database.ConnectionRef, None, "")
	requireField(t, want.HTTP.TLSPrivateKeyRef, None, "")
	requireField(t, want.Tokens.ServiceTTLSeconds, Default, 300)
	requireField(t, want.Sessions.Normal.IdleTimeoutSeconds, Default, 2592000)
	requireField[[]string](t, want.Web.AllowedOrigins, None, nil)
	requireField(t, want.HTTP.MaxHeaderBytes, Override, 40500)

	omitted, err := fromFile(t, minimal, env[1])
	if err != nil || !reflect.DeepEqual(want, omitted) {
		t.Fatal("empty and omitted objects produced different configurations")
	}
	for range 8 {
		t.Run("parallel", func(t *testing.T) {
			t.Parallel()
			got, err := load(env)
			if err != nil || !reflect.DeepEqual(want, got) {
				t.Fatal("identical inputs produced different configurations")
			}
		})
	}
}

func TestN01FileSelection(t *testing.T) {
	validPath := writeConfig(t, minimal)
	tests := []struct {
		name string
		env  []string
	}{
		{"missing", nil},
		{"empty", []string{"IAS_CONFIG_FILE="}},
		{"relative", []string{"IAS_CONFIG_FILE=relative.json"}},
		{"unexpanded", []string{"IAS_CONFIG_FILE=$HOME/config.json"}},
		{"unreadable", []string{"IAS_CONFIG_FILE=" + filepath.Join(t.TempDir(), "missing.json")}},
		{"directory", []string{"IAS_CONFIG_FILE=" + t.TempDir()}},
		{"multiple", []string{"IAS_CONFIG_FILE=" + validPath, "IAS_CONFIG_FILE=" + validPath}},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			if _, err := load(tt.env); err == nil {
				t.Fatal("file selection unexpectedly succeeded")
			}
		})
	}
}

func TestN09OverrideNames(t *testing.T) {
	names := []string{
		"IAS_CFG__SCHEMA_VERSION",
		"IAS_CFG__INSTANCE__NAME",
		"IAS_CFG__INSTANCE__CONFIGURATION_REVISION",
		"IAS_CFG__HTTP__TRANSPORT",
		"IAS_CFG__TOKENS__ISSUER",
		"IAS_CFG__TOKENS__NORMAL_AUDIENCE",
		"IAS_CFG__TOKENS__ADMINISTRATIVE_AUDIENCE",
		"IAS_CFG__PASSWORD__ARGON2_MEMORY_KIB",
		"IAS_CFG__PASSWORD__ARGON2_ITERATIONS",
		"IAS_CFG__PASSWORD__ARGON2_PARALLELISM",
		"IAS_CFG__PASSWORD__PEPPER_REF",
		"IAS_CFG__TOKENS__HUMAN_TTL_SECOND",
		"IAS_CFG__TOKENS__Human_TTL_SECONDS",
		"ias_cfg__TOKENS__HUMAN_TTL_SECONDS",
		"IAS_CFG__TOKENS",
	}
	path := "IAS_CONFIG_FILE=" + writeConfig(t, minimal)
	for _, name := range names {
		t.Run(name, func(t *testing.T) {
			_, err := load([]string{path, name + "={}"})
			if err == nil || !strings.Contains(err.Error(), "allowlist") {
				t.Fatal("expected override name rejection before parsing its value")
			}
		})
	}
	if _, err := load([]string{path, "IAS_CFG__HTTP__MAX_HEADER_BYTES=1", "IAS_CFG__HTTP__MAX_HEADER_BYTES=2"}); err == nil {
		t.Fatal("duplicate override was accepted")
	}
}

func TestN10OverrideValues(t *testing.T) {
	cases := []struct {
		name, assignment string
	}{
		{"bare-string", "PROXY__HEADER=forwarded"},
		{"empty", "PROXY__HEADER="},
		{"null", "PROXY__HEADER=null"},
		{"fraction", "TOKENS__HUMAN_TTL_SECONDS=600.0"},
		{"exponent", "TOKENS__HUMAN_TTL_SECONDS=6e2"},
		{"overflow", "TOKENS__HUMAN_TTL_SECONDS=9223372036854775808"},
		{"wrong-array-type", "WEB__ALLOWED_ORIGINS={}"},
		{"wrong-array-element", "WEB__ALLOWED_ORIGINS=[1]"},
		{"null-array-element", "WEB__ALLOWED_ORIGINS=[null]"},
		{"concatenated", "PROXY__HEADER=\"one\" \"two\""},
		{"invalid-utf8", "PROXY__HEADER=\"\xff\""},
	}
	path := "IAS_CONFIG_FILE=" + writeConfig(t, minimal)
	for _, tt := range cases {
		t.Run(tt.name, func(t *testing.T) {
			if _, err := load([]string{path, "IAS_CFG__" + tt.assignment}); err == nil {
				t.Fatal("invalid override value was accepted")
			}
		})
	}
}

func TestSEC01ErrorsDoNotContainInput(t *testing.T) {
	const dsn = "postgres://fixture-user:fixture-password@example.invalid/db"
	const secret = "fixture-secret-sentinel"
	const unknown = "fixture-unknown-property"
	const injected = "fixture-invalid-override"
	const badPath = "fixture-private-path"
	cases := []struct {
		name string
		env  []string
	}{
		{"file-type", []string{"IAS_CONFIG_FILE=" + writeConfig(t, `{"schema_version":"1","database":{"max_connections":"`+dsn+`"}}`)}},
		{"bad-key", []string{"IAS_CONFIG_FILE=" + writeConfig(t, `{"schema_version":"1","`+unknown+`":"`+secret+`"}`)}},
		{"path", []string{"IAS_CONFIG_FILE=" + filepath.Join(t.TempDir(), badPath)}},
		{"version", []string{"IAS_CONFIG_FILE=" + writeConfig(t, `{"schema_version":"`+secret+`"}`)}},
		{"override-type", []string{"IAS_CONFIG_FILE=" + writeConfig(t, minimal), "IAS_CFG__DATABASE__CONNECTION_REF=" + dsn}},
		{"override-name", []string{"IAS_CONFIG_FILE=" + writeConfig(t, minimal), "IAS_CFG__" + injected + "=" + secret}},
		{"override-number", []string{"IAS_CONFIG_FILE=" + writeConfig(t, minimal), "IAS_CFG__DATABASE__MAX_CONNECTIONS=92233720368547758083"}},
	}
	for _, tt := range cases {
		t.Run(tt.name, func(t *testing.T) {
			result, err := load(append(tt.env, "IAS_FIXTURE_SECRET="+secret))
			if err == nil {
				t.Fatal("invalid config unexpectedly accepted")
			}
			for _, sentinel := range []string{dsn, "fixture-password", secret, unknown, injected, badPath, "92233720368547758083"} {
				if strings.Contains(err.Error(), sentinel) {
					t.Fatal("error leaked a fixture value")
				}
			}
			if !reflect.DeepEqual(result, Config{}) {
				t.Fatal("failed load returned partially populated configuration")
			}
		})
	}
}
