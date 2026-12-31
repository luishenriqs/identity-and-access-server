#!/bin/sh

# IAS-BL-F00-002: local, vendor-neutral quality gate.

FINAL_STATUS=0
TMP_ROOT=
TMP_PARENT=

fail() {
    FINAL_STATUS=$1
    exit "$FINAL_STATUS"
}

cleanup() {
    original_status=$?
    trap - 0
    cleanup_status=0

    if [ "$FINAL_STATUS" -eq 0 ] && [ "$original_status" -ne 0 ]; then
        printf 'CLEANUP: status não classificado recebido antes do trap: %s; mapeado como preflight 2\n' "$original_status" >&2
        FINAL_STATUS=2
    fi

    if [ -n "$TMP_ROOT" ]; then
        if [ ! -d "$TMP_ROOT" ] || [ -L "$TMP_ROOT" ]; then
            printf '%s\n' 'CLEANUP: diretório temporário ausente ou inseguro; caminho preservado' >&2
            cleanup_status=1
        else
            resolved_root=$(CDPATH= cd -P "$TMP_ROOT" 2>/dev/null && pwd -P) || cleanup_status=1
            resolved_parent=$(CDPATH= cd -P "$TMP_PARENT" 2>/dev/null && pwd -P) || cleanup_status=1
            case "$resolved_root" in
                "$resolved_parent"/ias-f00-002.*) ;;
                *) cleanup_status=1 ;;
            esac
            if [ "$cleanup_status" -eq 0 ] &&
               [ -f "$resolved_root/.ias-f00-002-owned" ] &&
               [ ! -L "$resolved_root/.ias-f00-002-owned" ]; then
                if find "$resolved_root" -type d -exec chmod u+w {} + &&
                   rm -rf "$resolved_root" && [ ! -e "$resolved_root" ]; then
                    :
                else
                    cleanup_status=1
                fi
            else
                cleanup_status=1
            fi
            if [ "$cleanup_status" -ne 0 ]; then
                printf '%s\n' 'CLEANUP: falha de validação ou remoção do temporário; caminho preservado para inspeção' >&2
            fi
        fi
    fi

    if [ "$cleanup_status" -ne 0 ] && [ "$FINAL_STATUS" -eq 0 ]; then
        FINAL_STATUS=7
    fi
    exit "$FINAL_STATUS"
}

trap cleanup 0
trap 'exit 130' INT
trap 'exit 143' TERM

preflight_fail() {
    printf 'PREFLIGHT: %s; script_exit_code=2\n' "$1" >&2
    fail 2
}

printf '%s\n' 'PREFLIGHT: iniciando'

SCRIPT_DIR=$(CDPATH= cd -P "$(dirname "$0")" 2>/dev/null && pwd -P) || preflight_fail 'não foi possível resolver scripts/'
REPO_ROOT=$(CDPATH= cd -P "$SCRIPT_DIR/.." 2>/dev/null && pwd -P) || preflight_fail 'não foi possível resolver a raiz do módulo'
CURRENT_DIR=$(pwd -P) || preflight_fail 'não foi possível resolver o diretório atual'
if [ "$CURRENT_DIR" != "$REPO_ROOT" ]; then
    preflight_fail 'diretório atual não corresponde à raiz do módulo resolvida pelo script'
fi
[ -f ./go.mod ] && [ ! -L ./go.mod ] || preflight_fail 'go.mod ausente ou não regular'
[ -f ./cmd/ias/main.go ] && [ ! -L ./cmd/ias/main.go ] || preflight_fail 'cmd/ias/main.go ausente ou não regular'
if ! grep -Fx 'module github.com/luishenriqs/identity-and-access-server' ./go.mod >/dev/null; then
    preflight_fail 'declaração exata do módulo ausente ou divergente'
fi

for tool in go gofmt sha256sum mktemp rm chmod find env grep dirname sed mkdir; do
    command -v "$tool" >/dev/null 2>&1 || preflight_fail "ferramenta necessária ausente: $tool"
done

if go_version=$(go version 2>&1); then
    :
else
    go_status=$?
    printf '%s\n' "$go_version" >&2
    preflight_fail "go version falhou; exit_code_original=$go_status"
fi
printf 'PREFLIGHT: %s\n' "$go_version"
case "$go_version" in
    'go version go1.27.3 '*) ;;
    *) preflight_fail "versão Go incompatível: $go_version" ;;
esac

if ! command -v sed >/dev/null 2>&1; then
    preflight_fail 'ferramenta necessária ausente: sed'
fi
module_go=$(sed -n 's/^go[[:space:]][[:space:]]*//p' ./go.mod)
[ "$module_go" = '1.27.3' ] || preflight_fail "diretiva go de go.mod incompatível: ${module_go:-ausente}"
printf '%s\n' 'PREFLIGHT: go env GOOS GOARCH CGO_ENABLED GOTOOLCHAIN GOFLAGS'
if go env GOOS GOARCH CGO_ENABLED GOTOOLCHAIN GOFLAGS; then
    :
else
    tool_status=$?
    preflight_fail "go env falhou; exit_code_original=$tool_status"
fi

TMP_PARENT=${TMPDIR:-/tmp}
TMP_PARENT=$(CDPATH= cd -P "$TMP_PARENT" 2>/dev/null && pwd -P) || preflight_fail 'TMPDIR ausente ou não acessível'
TMP_ROOT=$(mktemp -d "$TMP_PARENT/ias-f00-002.XXXXXX") || {
    tool_status=$?
    TMP_ROOT=
    preflight_fail "mktemp falhou; exit_code_original=$tool_status"
}
resolved_tmp=$(CDPATH= cd -P "$TMP_ROOT" 2>/dev/null && pwd -P) || preflight_fail 'não foi possível validar temporário recém-criado'
case "$resolved_tmp" in
    "$TMP_PARENT"/ias-f00-002.*) ;;
    *) preflight_fail 'temporário criado fora do caminho canônico esperado' ;;
esac
TMP_ROOT=$resolved_tmp
(umask 077 && : > "$TMP_ROOT/.ias-f00-002-owned") || preflight_fail 'não foi possível criar marcador de propriedade'
mkdir -p "$TMP_ROOT/bin" "$TMP_ROOT/mod" "$TMP_ROOT/gocache" "$TMP_ROOT/gopath" "$TMP_ROOT/xdg" || preflight_fail 'não foi possível preparar diretórios temporários'

if [ ! -w "$TMP_ROOT/gocache" ] || [ ! -w "$TMP_ROOT/xdg" ]; then
    preflight_fail 'GOCACHE ou XDG_CACHE_HOME temporário não gravável'
fi
GOCACHE=$TMP_ROOT/gocache
XDG_CACHE_HOME=$TMP_ROOT/xdg
export GOCACHE XDG_CACHE_HOME

if mod_sha=$(sha256sum ./go.mod 2>&1); then
    :
else
    tool_status=$?
    printf '%s\n' "$mod_sha" >&2
    preflight_fail "sha256sum go.mod falhou; exit_code_original=$tool_status"
fi
mod_sha=${mod_sha%% *}
printf 'PREFLIGHT: go.mod sha256=%s\n' "$mod_sha"

printf '%s\n' 'PREFLIGHT: instalando Staticcheck pinado em ambiente temporário'
if (cd "$TMP_ROOT" && env GOBIN="$TMP_ROOT/bin" GOMODCACHE="$TMP_ROOT/mod" GOCACHE="$TMP_ROOT/gocache" GOPATH="$TMP_ROOT/gopath" GOTOOLCHAIN=local GOFLAGS= go install honnef.co/go/tools/cmd/staticcheck@v0.8.2); then
    :
else
    tool_status=$?
    printf 'PREFLIGHT: instalação Staticcheck falhou; exit_code_original=%s; script_exit_code=2\n' "$tool_status" >&2
    fail 2
fi

if staticcheck_version=$(env XDG_CACHE_HOME="$TMP_ROOT/xdg" GOCACHE="$TMP_ROOT/gocache" "$TMP_ROOT/bin/staticcheck" -version 2>&1); then
    printf 'PREFLIGHT: %s\n' "$staticcheck_version"
else
    tool_status=$?
    printf '%s\n' "$staticcheck_version" >&2
    printf 'PREFLIGHT: staticcheck -version falhou; exit_code_original=%s; script_exit_code=2\n' "$tool_status" >&2
    fail 2
fi
[ "$staticcheck_version" = 'staticcheck 2026.2.2 (0.8.2)' ] || preflight_fail "versão Staticcheck incompatível: $staticcheck_version"

export GOFLAGS=
printf '%s\n' 'PREFLIGHT: PASS'

printf '%s\n' 'FMT: gofmt -s -l .'
if fmt_output=$(gofmt -s -l .); then
    fmt_status=0
else
    fmt_status=$?
fi
if [ -n "$fmt_output" ]; then
    printf '%s\n' "$fmt_output"
    printf 'FMT: divergência ou falha; exit_code_original=%s; script_exit_code=3\n' "$fmt_status" >&2
    fail 3
fi
[ "$fmt_status" -eq 0 ] || {
    printf 'FMT: gofmt falhou; exit_code_original=%s; script_exit_code=3\n' "$fmt_status" >&2
    fail 3
}
printf '%s\n' 'FMT: PASS'

printf '%s\n' 'VET: go vet ./...'
if go vet ./...; then
    :
else
    tool_status=$?
    printf 'VET: exit_code_original=%s; script_exit_code=4\n' "$tool_status" >&2
    fail 4
fi
printf '%s\n' 'VET: PASS'

printf '%s\n' 'STATICCHECK: staticcheck ./...'
if (cd "$REPO_ROOT" && env PATH="$TMP_ROOT/bin:$PATH" XDG_CACHE_HOME="$TMP_ROOT/xdg" GOCACHE="$TMP_ROOT/gocache" staticcheck ./...); then
    :
else
    tool_status=$?
    printf 'STATICCHECK: exit_code_original=%s; script_exit_code=5\n' "$tool_status" >&2
    fail 5
fi
printf '%s\n' 'STATICCHECK: PASS'

if GOOS_VALUE=$(go env GOOS) &&
   GOARCH_VALUE=$(go env GOARCH) &&
   CGO_VALUE=$(go env CGO_ENABLED) &&
   GOTOOLCHAIN_VALUE=$(go env GOTOOLCHAIN); then
    :
else
    tool_status=$?
    printf 'BUILD: go env falhou; exit_code_original=%s; script_exit_code=2\n' "$tool_status" >&2
    fail 2
fi
printf 'BUILD: GOOS=%s GOARCH=%s CGO_ENABLED=%s GOFLAGS=<empty> GOTOOLCHAIN=%s\n' "$GOOS_VALUE" "$GOARCH_VALUE" "$CGO_VALUE" "$GOTOOLCHAIN_VALUE"

mkdir -p "$TMP_ROOT/build-1" "$TMP_ROOT/build-2" || fail 6
printf '%s\n' 'BUILD-1: go build -trimpath -buildvcs=false'
if go build -trimpath -buildvcs=false -o "$TMP_ROOT/build-1/ias" ./cmd/ias; then
    :
else
    tool_status=$?
    printf 'BUILD-1: exit_code_original=%s; script_exit_code=6\n' "$tool_status" >&2
    fail 6
fi

printf '%s\n' 'BUILD-2: go build -trimpath -buildvcs=false'
if go build -trimpath -buildvcs=false -o "$TMP_ROOT/build-2/ias" ./cmd/ias; then
    :
else
    tool_status=$?
    printf 'BUILD-2: exit_code_original=%s; script_exit_code=6\n' "$tool_status" >&2
    fail 6
fi

printf '%s\n' 'SHA256: comparando artefatos'
hash_one=$(sha256sum "$TMP_ROOT/build-1/ias" 2>&1) || {
    tool_status=$?
    printf '%s\n' "$hash_one" >&2
    printf 'SHA256: primeiro hash falhou; exit_code_original=%s; script_exit_code=6\n' "$tool_status" >&2
    fail 6
}
hash_two=$(sha256sum "$TMP_ROOT/build-2/ias" 2>&1) || {
    tool_status=$?
    printf '%s\n' "$hash_two" >&2
    printf 'SHA256: segundo hash falhou; exit_code_original=%s; script_exit_code=6\n' "$tool_status" >&2
    fail 6
}
hash_one=${hash_one%% *}
hash_two=${hash_two%% *}
printf 'SHA256: BUILD-1=%s\nSHA256: BUILD-2=%s\n' "$hash_one" "$hash_two"
[ "$hash_one" = "$hash_two" ] || {
    printf '%s\n' 'SHA256: divergência; script_exit_code=6' >&2
    fail 6
}
printf '%s\n' 'SHA256: PASS'
printf '%s\n' 'QUALITY: PASS'
exit 0
