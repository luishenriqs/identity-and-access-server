#!/bin/sh
set -eu

fail() {
    printf '%s\n' "$1" >&2
    exit 2
}

[ "$#" -eq 1 ] || fail 'usage: sh scripts/test.sh unit|integration'
require_command() {
    command -v "$1" >/dev/null 2>&1 || fail "required command unavailable: $1"
}

case "$1" in
    unit) set -- ;;
    integration) set -- -tags=integration ;;
    *) fail 'usage: sh scripts/test.sh unit|integration' ;;
esac

for tool in go dirname grep mktemp rm rmdir; do
    require_command "$tool"
done

root=$(CDPATH= cd -P -- "$(dirname -- "$0")/.." 2>/dev/null && pwd -P) ||
    fail 'could not resolve the module root'
[ "$(pwd -P)" = "$root" ] || fail 'run scripts/test.sh from the IAS module root'
[ -f go.mod ] && [ ! -L go.mod ] || fail 'go.mod must be a regular file'
grep -Fx 'module github.com/luishenriqs/identity-and-access-server' go.mod >/dev/null ||
    fail 'unexpected module declaration'
export GOTOOLCHAIN=local GOWORK=off
gomod=$(go env GOMOD 2>/dev/null) || fail 'could not determine the active Go module'
[ "$gomod" = "$root/go.mod" ] || fail 'unexpected active Go module'
version=$(go version 2>/dev/null) || fail 'go version failed'
case "$version" in
    'go version go1.27.3 '*) ;;
    *) fail 'Go 1.27.3 is required' ;;
esac
cgo=$(go env CGO_ENABLED 2>/dev/null) || fail 'could not determine CGO_ENABLED'
[ "$cgo" = 1 ] || fail 'CGO must be enabled for -race'
compiler=$(go env CC 2>/dev/null) || fail 'could not determine the C compiler'
require_command "${compiler%% *}"

if [ "$#" -ne 0 ]; then
    require_command docker
    require_command timeout
    timeout 15 docker info --format '{{.ServerVersion}}' >/dev/null 2>&1 ||
        fail 'Docker Engine unavailable for integration tests'
fi

parent=$(CDPATH= cd -P -- "${TMPDIR:-/tmp}" 2>/dev/null && pwd -P) ||
    fail 'TMPDIR is missing or inaccessible'
[ -w "$parent" ] || fail 'TMPDIR is not writable'
TMPDIR=$parent
export TMPDIR
umask 077

tmp=
marker=
child=
cleanup() {
    result=$?
    trap - 0
    trap '' HUP INT TERM
    if [ -n "$tmp" ]; then
        if [ -d "$tmp" ] && [ ! -L "$tmp" ] &&
            [ "$(CDPATH= cd -P -- "$tmp" 2>/dev/null && pwd -P)" = "$tmp" ] &&
            [ -f "$marker" ] && [ ! -L "$marker" ] &&
            IFS= read -r owner < "$marker" && [ "$owner" = "$$" ] &&
            rm -f -- "$tmp/coverage.out" "$marker" && rmdir -- "$tmp"; then
            :
        else
            printf '%s\n' 'could not clean the private coverage directory' >&2
            [ "$result" -ne 0 ] || result=2
        fi
    fi
    exit "$result"
}

signal_exit() {
    trap '' HUP INT TERM
    if [ -n "$child" ]; then
        kill -s TERM "$child" 2>/dev/null || :
        wait "$child" || :
    fi
    exit "$1"
}

trap cleanup 0
trap 'signal_exit 129' HUP
trap 'signal_exit 130' INT
trap 'signal_exit 143' TERM

tmp=$(mktemp -d "${parent%/}/ias-test.XXXXXXXXXX") || fail 'could not create private coverage directory'
case "$tmp" in
    "${parent%/}"/ias-test.*) ;;
    *) tmp=; fail 'temporary directory outside TMPDIR' ;;
esac
[ -d "$tmp" ] && [ ! -L "$tmp" ] || fail 'invalid private coverage directory'
marker="$tmp/.ias-owner"
if ! printf '%s\n' "$$" > "$marker"; then
    rmdir -- "$tmp" || :
    tmp=
    fail 'could not mark the private coverage directory'
fi

if [ "${IAS_TEST_COVERPROFILE+x}" = x ]; then
    for tool in stat ln id cat; do
        require_command "$tool"
    done
    case "$IAS_TEST_COVERPROFILE" in
        /*/*) ;;
        *) fail 'coverage export requires an absolute file path' ;;
    esac
    cover_parent=${IAS_TEST_COVERPROFILE%/*}
    cover_name=${IAS_TEST_COVERPROFILE##*/}
    case "$cover_name" in
        ''|.|..) fail 'invalid coverage export filename' ;;
    esac
    [ -n "$cover_parent" ] &&
        [ "$(CDPATH= cd -P -- "$cover_parent" 2>/dev/null && pwd -P)" = "$cover_parent" ] &&
        [ "$(stat -c '%a:%u' -- "$cover_parent")" = "700:$(id -u)" ] ||
        fail 'coverage export requires a private canonical parent directory'
    [ ! -e "$IAS_TEST_COVERPROFILE" ] && [ ! -L "$IAS_TEST_COVERPROFILE" ] ||
        fail 'coverage export destination already exists'
fi

go test -race -json -coverprofile="$tmp/coverage.out" "$@" ./... &
child=$!
if wait "$child"; then
    result=0
else
    result=$?
fi
child=
if [ "${IAS_TEST_COVERPROFILE+x}" = x ]; then
    # Copy into a private file on the target filesystem and publish without replacement.
    if ! (
        CDPATH= cd -P -- "$cover_parent" &&
            [ "$(pwd -P)" = "$cover_parent" ] &&
            [ "$(stat -c '%a:%u' -- .)" = "700:$(id -u)" ] || exit 1
        export_tmp=$(mktemp -- "./.ias-cover.XXXXXXXXXX") || exit 1
        trap 'rm -f -- "$export_tmp"' 0
        trap 'exit 1' HUP INT TERM
        [ -s "$tmp/coverage.out" ] && [ ! -L "$tmp/coverage.out" ] &&
            cat -- "$tmp/coverage.out" > "$export_tmp" &&
            ln -T -- "$export_tmp" "./$cover_name"
    ); then
        printf '%s\n' 'coverage export failed' >&2
        [ "$result" -ne 0 ] || result=2
    fi
fi
exit "$result"
