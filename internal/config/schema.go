package config

import "encoding/json"

// Origin identifies where a configuration field obtained its value.
type Origin string

const (
	None     Origin = "none"
	Default  Origin = "default"
	File     Origin = "file"
	Override Origin = "override"
)

// Field carries a typed value and its origin. An omitted field has Origin None.
type Field[T string | int64 | []string] struct {
	Value  T
	Origin Origin
}

// Config is the structurally parsed schema 1 configuration.
type Config struct {
	SchemaVersion Field[string]
	Instance      struct {
		Name                  Field[string]
		ConfigurationRevision Field[string]
	}
	Database struct {
		ConnectionRef  Field[string]
		MaxConnections Field[int64]
	}
	HTTP struct {
		ListenAddress      Field[string]
		Transport          Field[string]
		MaxHeaderBytes     Field[int64]
		TLSCertificateFile Field[string]
		TLSPrivateKeyRef   Field[string]
	}
	Tokens struct {
		Issuer                 Field[string]
		NormalAudience         Field[string]
		AdministrativeAudience Field[string]
		HumanTTLSeconds        Field[int64]
		ServiceTTLSeconds      Field[int64]
	}
	Sessions struct {
		Normal         SessionTimeouts
		Administrative SessionTimeouts
	}
	Web struct {
		AllowedOrigins Field[[]string]
	}
	Proxy struct {
		TrustedCIDRs Field[[]string]
		Header       Field[string]
	}
	Password struct {
		Argon2MemoryKiB   Field[int64]
		Argon2Iterations  Field[int64]
		Argon2Parallelism Field[int64]
		BlocklistFile     Field[string]
		PepperRef         Field[string]
	}
	Secrets struct {
		RateLimitHMACRef            Field[string]
		IdempotencyHMACRef          Field[string]
		IdempotencyPreviousHMACRefs Field[[]string]
		ServiceCredentialHMACRef    Field[string]
	}
}

// SessionTimeouts holds the statically configured timeouts for a session category.
type SessionTimeouts struct {
	IdleTimeoutSeconds     Field[int64]
	AbsoluteTimeoutSeconds Field[int64]
}

type property struct {
	path        string
	overridable bool
	read        func(*json.Decoder, Origin) error
	setDefault  func()
}

func bind[T string | int64 | []string](path string, field *Field[T], overridable bool, fallback ...T) property {
	field.Origin = None
	p := property{
		path: path, overridable: overridable,
		read: func(decoder *json.Decoder, origin Origin) error {
			if err := readValue(decoder, &field.Value); err != nil {
				return err
			}
			field.Origin = origin
			return nil
		},
	}
	if len(fallback) != 0 {
		p.setDefault = func() {
			if field.Origin == None {
				*field = Field[T]{Value: fallback[0], Origin: Default}
			}
		}
	}
	return p
}

// catalog follows the closed list in document 11 §3.7.1.
func catalog(c *Config) []property {
	return []property{
		bind("schema_version", &c.SchemaVersion, false),
		bind("instance.name", &c.Instance.Name, false),
		bind("instance.configuration_revision", &c.Instance.ConfigurationRevision, false),
		bind("database.connection_ref", &c.Database.ConnectionRef, true),
		bind("database.max_connections", &c.Database.MaxConnections, true),
		bind("http.listen_address", &c.HTTP.ListenAddress, true),
		bind("http.transport", &c.HTTP.Transport, false),
		bind("http.max_header_bytes", &c.HTTP.MaxHeaderBytes, true, 32768),
		bind("http.tls_certificate_file", &c.HTTP.TLSCertificateFile, true),
		bind("http.tls_private_key_ref", &c.HTTP.TLSPrivateKeyRef, true),
		bind("tokens.issuer", &c.Tokens.Issuer, false),
		bind("tokens.normal_audience", &c.Tokens.NormalAudience, false),
		bind("tokens.administrative_audience", &c.Tokens.AdministrativeAudience, false),
		bind("tokens.human_ttl_seconds", &c.Tokens.HumanTTLSeconds, true, 600),
		bind("tokens.service_ttl_seconds", &c.Tokens.ServiceTTLSeconds, true, 300),
		bind("sessions.normal.idle_timeout_seconds", &c.Sessions.Normal.IdleTimeoutSeconds, true, 2592000),
		bind("sessions.normal.absolute_timeout_seconds", &c.Sessions.Normal.AbsoluteTimeoutSeconds, true, 7776000),
		bind("sessions.administrative.idle_timeout_seconds", &c.Sessions.Administrative.IdleTimeoutSeconds, true, 43200),
		bind("sessions.administrative.absolute_timeout_seconds", &c.Sessions.Administrative.AbsoluteTimeoutSeconds, true, 604800),
		bind("web.allowed_origins", &c.Web.AllowedOrigins, true),
		bind("proxy.trusted_cidrs", &c.Proxy.TrustedCIDRs, true, []string{}),
		bind("proxy.header", &c.Proxy.Header, true, "none"),
		bind("password.argon2_memory_kib", &c.Password.Argon2MemoryKiB, false, 19456),
		bind("password.argon2_iterations", &c.Password.Argon2Iterations, false, 2),
		bind("password.argon2_parallelism", &c.Password.Argon2Parallelism, false, 1),
		bind("password.blocklist_file", &c.Password.BlocklistFile, true),
		bind("password.pepper_ref", &c.Password.PepperRef, false),
		bind("secrets.rate_limit_hmac_ref", &c.Secrets.RateLimitHMACRef, true),
		bind("secrets.idempotency_hmac_ref", &c.Secrets.IdempotencyHMACRef, true),
		bind("secrets.idempotency_previous_hmac_refs", &c.Secrets.IdempotencyPreviousHMACRefs, true, []string{}),
		bind("secrets.service_credential_hmac_ref", &c.Secrets.ServiceCredentialHMACRef, true),
	}
}
