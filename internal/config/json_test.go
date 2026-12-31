package config

import (
	"math"
	"strings"
	"testing"
)

type rejectedJSON struct {
	name  string
	input string
}

func rejectJSON(t *testing.T, cases []rejectedJSON) {
	t.Helper()
	for _, tt := range cases {
		t.Run(tt.name, func(t *testing.T) {
			if _, err := fromFile(t, tt.input); err == nil {
				t.Fatal("invalid configuration file was accepted")
			}
		})
	}
}

func TestN02JSONSyntax(t *testing.T) {
	rejectJSON(t, []rejectedJSON{
		{"invalid-utf8", "{\"schema_version\":\"1\",\"instance\":{\"name\":\"\xff\"}}"},
		{"array-root", "[]"},
		{"string-root", `"scalar"`},
		{"comments", `{"schema_version":"1" /* comment */}`},
		{"truncated", `{"schema_version":"1"`},
		{"truncated-escape", `{"schema_version":"1\`},
		{"truncated-unicode-escape", `{"schema_version":"\u00`},
		{"trailing-comma", `{"schema_version":"1",}`},
		{"trailing-data", minimal + " {}"},
		{"trailing-invalid-data", minimal + " ?"},
		{"unpaired-high-surrogate", `{"schema_version":"1","instance":{"name":"\uD800"}}`},
		{"unpaired-low-surrogate", `{"schema_version":"1","instance":{"name":"\uDC00"}}`},
		{"invalid-pair", `{"schema_version":"1","instance":{"name":"\uD800\u0041"}}`},
	})

	c, err := fromFile(t, `{"schema_version":"1","instance":{"name":"  \uD83D\uDE00 � \\uD800  "}}`)
	if err != nil {
		t.Fatal(err)
	}
	requireField(t, c.Instance.Name, File, "  😀 � \\uD800  ")
}

func TestN03SchemaVersion(t *testing.T) {
	rejectJSON(t, []rejectedJSON{
		{"omitted", "{}"},
		{"other-version", `{"schema_version":"2"}`},
		{"number", `{"schema_version":1}`},
		{"null", `{"schema_version":null}`},
		{"space", `{"schema_version":"1 "}`},
	})
}

func TestN04DuplicateKeys(t *testing.T) {
	rejectJSON(t, []rejectedJSON{
		{"root", `{"schema_version":"1","schema_version":"1"}`},
		{"group", `{"schema_version":"1","sessions":{"normal":{},"normal":{}}}`},
		{"leaf", `{"schema_version":"1","sessions":{"normal":{"idle_timeout_seconds":1,"idle_timeout_seconds":2}}}`},
		{"escaped-leaf", `{"schema_version":"1","instance":{"name":"a","n\u0061me":"b"}}`},
	})
}

func TestN05UnknownFields(t *testing.T) {
	rejectJSON(t, []rejectedJSON{
		{"root-field", `{"schema_version":"1","extra":true}`},
		{"nested-field", `{"schema_version":"1","sessions":{"normal":{"extra":true}}}`},
		{"unknown-group", `{"schema_version":"1","observability":{}}`},
		{"literal-dot", `{"schema_version":"1","instance.name":"a"}`},
		{"nested-literal-dot", `{"schema_version":"1","sessions":{"normal.idle_timeout_seconds":1}}`},
		{"case-variant", `{"schema_version":"1","Instance":{}}`},
	})
}

func TestN06NullValues(t *testing.T) {
	rejectJSON(t, []rejectedJSON{
		{"root", "null"},
		{"optional", `{"schema_version":"1","password":{"pepper_ref":null}}`},
		{"with-default", `{"schema_version":"1","http":{"max_header_bytes":null}}`},
		{"group", `{"schema_version":"1","sessions":{"normal":null}}`},
		{"array", `{"schema_version":"1","proxy":{"trusted_cidrs":null}}`},
		{"element", `{"schema_version":"1","proxy":{"trusted_cidrs":[null]}}`},
	})
}

func TestN07TypeAndIntegerRepresentation(t *testing.T) {
	const integerField = `{"schema_version":"1","tokens":{"human_ttl_seconds":`
	rejectJSON(t, []rejectedJSON{
		{"boolean", integerField + "true}}"},
		{"string-coercion", integerField + `"600"}}`},
		{"fraction", integerField + "600.0}}"},
		{"exponent", integerField + "6e2}}"},
		{"leading-zero", integerField + "0600}}"},
		{"plus-sign", integerField + "+600}}"},
		{"positive-overflow", integerField + "9223372036854775808}}"},
		{"negative-overflow", integerField + "-9223372036854775809}}"},
		{"array-in-string", `{"schema_version":"1","instance":{"name":[]}}`},
		{"object-in-array", `{"schema_version":"1","proxy":{"trusted_cidrs":[{}]}}`},
		{"array-in-object", `{"schema_version":"1","sessions":[]}`},
	})
	c, err := fromFile(t, `{"schema_version":"1","tokens":{"human_ttl_seconds":-9223372036854775808,
		"service_ttl_seconds":9223372036854775807},"http":{"max_header_bytes":-0}}`)
	if err != nil {
		t.Fatal(err)
	}
	requireField[int64](t, c.Tokens.HumanTTLSeconds, File, math.MinInt64)
	requireField[int64](t, c.Tokens.ServiceTTLSeconds, File, math.MaxInt64)
	requireField(t, c.HTTP.MaxHeaderBytes, File, 0)
}

func TestN08OverrideCannotRepairFile(t *testing.T) {
	for _, value := range []string{`"bad"`, "null", "600.0", "6e2"} {
		_, err := fromFile(t, `{"schema_version":"1","tokens":{"human_ttl_seconds":`+value+"}}",
			"IAS_CFG__TOKENS__HUMAN_TTL_SECONDS=600")
		if err == nil || !strings.Contains(err.Error(), "configuration property tokens.human_ttl_seconds") {
			t.Fatal("expected the malformed file property to fail before applying overrides")
		}
	}
}
