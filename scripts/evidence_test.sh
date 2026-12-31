#!/bin/sh
set -eu
umask 077

root=$(pwd -P)
[ -f scripts/evidence.sh ] && [ -f scripts/test.sh ] || {
    printf '%s\n' 'run scripts/evidence_test.sh from the IAS module root' >&2
    exit 2
}
temp=$(mktemp -d /tmp/ias-evidence-tests.XXXXXXXXXX)
printf '%s\n' "$$" > "$temp/.owner"
cleanup() {
    result=$?
    trap - 0
    case "$temp" in
        /tmp/ias-evidence-tests.*)
            if [ ! -L "$temp" ] && [ ! -L "$temp/.owner" ] &&
                [ "$(cat "$temp/.owner")" = "$$" ]; then
                rm -rf -- "$temp" || result=1
            else
                result=1
            fi
            ;;
        *) result=1 ;;
    esac
    exit "$result"
}
trap cleanup 0
trap 'exit 1' HUP INT TERM

fail() {
    printf 'FAIL %s\n' "$*" >&2
    exit 1
}
pass() { printf 'PASS %s\n' "$*"; }

baseline=$(git rev-parse HEAD)
git clone --quiet --shared --no-checkout -- "$root" "$temp/repo"
git -C "$temp/repo" -c advice.detachedHead=false checkout --quiet --detach "$baseline"
mkdir "$temp/output" "$temp/bin" "$temp/worker"
export TMPDIR="$temp/worker"
cd "$temp/repo"
cp "$root/scripts/evidence.sh" scripts/evidence.sh
cp "$root/scripts/test.sh" "$temp/current-test.sh"
cp scripts/test.sh "$temp/legacy-test.sh"

# EVD-03/04 use the real upstream harness and Go in the disposable checkout.
cp "$temp/current-test.sh" scripts/test.sh
cat > internal/clock/evidence_fixture_test.go <<'GO'
package clock

import "testing"

func TestEvidenceIntentionalFailure(t *testing.T) {
    t.Fatal("intentional evidence fixture failure")
}
GO

run_evidence() {
    case_id=$1
    want=$2
    shift 2
    observed=0
    sh scripts/evidence.sh "$@" > "$temp/$case_id.stdout" 2> "$temp/$case_id.stderr" || observed=$?
    if [ "$observed" -ne "$want" ]; then
        cat "$temp/$case_id.stderr" >&2
        fail "$case_id expected=$want actual=$observed"
    fi
    printf 'command=sh scripts/evidence.sh %s <fixture-destination> exit=%s case=%s\n' "$1" "$observed" "$case_id"
}

run_evidence intentional_failure 3 unit "$temp/output/failed"
grep -q '"overall_result": "failed"' "$temp/output/failed/manifest.json" || fail EVD-04
grep -q '"exit_code": 1' "$temp/output/failed/manifest.json" || fail EVD-04
grep -q 'intentional evidence fixture failure' "$temp/output/failed/race-report.txt" || fail EVD-04
(cd "$temp/output/failed" && sha256sum --strict --check SHA256SUMS >/dev/null)
pass 'EVD-04 run failed, original exit=1 preserved, evidence exit=3'

cat > internal/clock/evidence_fixture_test.go <<'GO'
package clock

import "testing"

func TestEvidenceIntentionalRace(t *testing.T) {
    var value int
    ready := make(chan struct{})
    done := make(chan struct{})
    go func() {
        <-ready
        value++
        close(done)
    }()
    close(ready)
    value++
    <-done
    t.Log(value)
}
GO
run_evidence actual_race 3 unit "$temp/output/raced"
grep -q '"race_detected": true' "$temp/output/raced/manifest.json" || fail EVD-03
grep -q 'WARNING: DATA RACE' "$temp/output/raced/race-report.txt" || fail EVD-03
grep -q 'go test -race -json' "$temp/output/raced/race-report.txt" || fail EVD-03
pass 'EVD-03 real Go race detector, failed manifest and detector output'
rm -- internal/clock/evidence_fixture_test.go

# This fixture emits a closed stream for the actual package inventory. Each test
# changes one property so the expected status can be attributed to that change.
cat > scripts/test.sh <<'FIXTURE'
#!/bin/sh
set -eu
suite=$1
case "${CASE-}" in
    interrupt) : > "$READY"; exec sleep 60 ;;
    mutate) printf '%s\n' 'changed during harness' >> scripts/evidence.sh ;;
    move_head)
        if git symbolic-ref -q HEAD >/dev/null; then
            exit 1
        fi
        # Change only the detached HEAD so the modified harness stays in place.
        git update-ref --no-deref HEAD "$EVD13_HEAD_TARGET" "$EVD13_HEAD_BEFORE"
        ;;
    cleanup)
        blocked="${IAS_TEST_COVERPROFILE%/*}/blocked"
        mkdir "$blocked"
        printf '%s\n' 'staging cleanup fixture' > "$blocked/owned"
        chmod 000 "$blocked"
        ;;
esac
module=github.com/luishenriqs/identity-and-access-server
packages="cmd/ias internal/clock"
[ "$suite" = unit ] || packages="$packages internal/testutil"
for pkg in $packages; do
    if [ "${CASE-}" = suite_failure ] && [ "$suite" = unit ] && [ "$pkg" = internal/clock ]; then
        printf '{"Action":"start","Package":"%s/%s"}\n' "$module" "$pkg"
        printf '{"Action":"fail","Package":"%s/%s"}\n' "$module" "$pkg"
        continue
    fi
    if [ "${CASE-}" = closed_prefix ] && [ "$pkg" = internal/clock ]; then continue; fi
    printf '{"Action":"start","Package":"%s/%s"}\n' "$module" "$pkg"
    case "${CASE-}:$pkg" in
        open_package:internal/clock)
            printf '{"Action":"run","Package":"%s/%s","Test":"TestFixture"}\n' "$module" "$pkg"
            printf '{"Action":"pass","Package":"%s/%s","Test":"TestFixture"}\n' "$module" "$pkg"
            continue
            ;;
        bad_json:internal/clock)
            printf '{"Action":\n'
            continue
            ;;
        partial_line:internal/clock)
            printf '{"Action":"pass","Package":"%s/' "$module"
            continue
            ;;
        secrets:internal/clock)
            printf '{"Action":"output","Package":"%s/%s","Output":"Authorization: Bearer fixture-auth\\nCookie: fixture-cookie\\nSet-Cookie: fixture-set-cookie\\npostgres://fixture-us:fixture-pw@localhost/db\\npassword=fixture-pass\\neyJhbGciOiJub25lIn0.eyJzdWIiOiIxIn0.YWJj\\n$argon2id$v=19$fixture-digest\\nsynthetic-test-password\\nIAS_SENTINEL_CUSTOM_fixture-secret\\n-----BEGIN PRIVATE KEY-----\\n"}\n' "$module" "$pkg"
            printf '{"Action":"output","Package":"%s/%s","Output":"fixture-pem-body\\n-----END PRIVATE KEY-----\\nordinary output\\n","client_secret":"fixture-json-secret"}\n' "$module" "$pkg"
            ;;
        build_fail:internal/clock)
            printf '{"Action":"build-output","ImportPath":"%s/%s","Output":"fixture compile failure\\n"}\n' "$module" "$pkg"
            printf '{"Action":"build-fail","ImportPath":"%s/%s"}\n' "$module" "$pkg"
            printf '{"Action":"fail","Package":"%s/%s","FailedBuild":"%s/%s"}\n' "$module" "$pkg" "$module" "$pkg"
            continue
            ;;
        false_pass:internal/clock)
            printf '{"Action":"fail","Package":"%s/%s"}\n' "$module" "$pkg"
            continue
            ;;
    esac
    printf '{"Action":"output","Package":"%s/%s","Output":"fixture suite=%s\\n"}\n' "$module" "$pkg" "$suite"
    printf '{"Action":"pass","Package":"%s/%s"}\n' "$module" "$pkg"
done
case "${CASE-}" in
    no_profile|cleanup) ;;
    bad_profile) printf 'mode: count\ninvalid\n' > "$IAS_TEST_COVERPROFILE" ;;
    sensitive_profile)
        printf 'mode: atomic\n%s/internal/clock/IAS_SENTINEL_PROFILE.go:16.33,18.2 1 1\n' "$module" > "$IAS_TEST_COVERPROFILE" ;;
    *) printf 'mode: atomic\n%s/internal/clock/clock.go:16.33,18.2 1 1\n' "$module" > "$IAS_TEST_COVERPROFILE" ;;
esac
case "${CASE-}" in
    stderr_race) printf 'WARNING: DATA RACE\n' >&2 ;;
    secrets) printf 'Authorization: Bearer fixture-stderr-secret\n' >&2 ;;
    build_fail|false_failure) exit 1 ;;
    suite_failure) [ "$suite" != unit ] || exit 1 ;;
esac
FIXTURE

for scenario in bad_json partial_line open_package closed_prefix false_pass false_failure; do
    CASE=$scenario run_evidence "$scenario" 4 unit "$temp/output/$scenario"
    [ ! -e "$temp/output/$scenario" ] || fail "$scenario was published"
done
CASE=build_fail run_evidence build_fail 3 unit "$temp/output/build_fail"
grep -q 'fixture compile failure' "$temp/output/build_fail/race-report.txt" || fail 'lost build diagnostic'
pass 'EVD-05 malformed, line truncation, event-boundary truncation, inconsistent exits and build failure'

for scenario in no_profile bad_profile; do
    CASE=$scenario run_evidence "$scenario" 4 unit "$temp/output/$scenario"
    [ ! -e "$temp/output/$scenario" ] || fail "$scenario was published"
done
pass 'EVD-06 missing and corrupt coverage blocked'

run_evidence optional 0 unit "$temp/output/optional"
for slot in openapi-validation.log load-test-summary.json; do
    [ ! -e "$temp/output/optional/$slot" ] || fail EVD-07
done
[ "$(grep -c '"status": "not_applicable"' "$temp/output/optional/manifest.json")" = 2 ] || fail EVD-07
[ "$(grep -c '"producer_required": false' "$temp/output/optional/manifest.json")" = 2 ] || fail EVD-07
pass 'EVD-07 both slots justified and absent'
CASE=suite_failure run_evidence all_unit_failed 3 all "$temp/output/all_unit_failed"
all_failed="$temp/output/all_unit_failed"
grep -q '"canonical_suite": "integration"' "$all_failed/manifest.json" || fail 'canonical suite'
grep -q '"overall_result": "failed"' "$all_failed/manifest.json" || fail 'global status'
for artifact in test-results.json coverage.out coverage.html race-report.txt; do
    cmp "$all_failed/$artifact" "$all_failed/runs/integration/$artifact"
done
grep -q 'result: failed' "$all_failed/runs/unit/race-report.txt" || fail 'unit status'
grep -q 'result: passed' "$all_failed/runs/integration/race-report.txt" || fail 'integration status'
pass 'all retains both suites and rejects an independent unit failure'


# Test the production status/verification functions, including future producer
# states, without enabling any F11 producer or changing the public CLI.
mkdir "$temp/go"
awk '/^package main$/{printing=1} /^GO$/{printing=0} printing' scripts/evidence.sh > "$temp/go/main.go"
cat > "$temp/go/main_test.go" <<'GO'
package main

import (
    "fmt"
    "os"
    "path/filepath"
    "strings"
    "testing"
)

func TestRequiredProducer(t *testing.T) {
    for _, tc := range []struct {
        executed, valid bool
        exit int
        want string
        wantExit int
    }{
        {false, false, -1, "not_run", 4},
        {true, false, 0, "invalid", 4},
        {true, true, 1, "failed", 3},
        {true, true, 0, "passed", 0},
    } {
        status := producerStatus(true, tc.executed, tc.valid, tc.exit)
        if status != tc.want || optionalExit(producer{Required: true, Status: status}) != tc.wantExit {
            t.Fatalf("unexpected status for %+v: %s", tc, status)
        }
    }
    if optionalExit(producer{Required: true, Status: "not_applicable"}) == 0 {
        t.Fatal("required producer accepted as not applicable")
    }
}

func TestIndependentScan(t *testing.T) {
    dir := t.TempDir()
    for path, raw := range map[string]string{
        "coverage.html": "<html>Cookie&#58; injected</html>",
        "manifest.json": "{\"branch\":\"IAS_SENTINEL_CUSTOM_for_manifest\"}",
        "test-results.json": "{\"Output\":\"Authorization\\u003a Bearer injected\"}\n",
        "race-report.txt": "http%3A%2F%2Fuser%3Apw%40example.test",
    } {
        path = filepath.Join(dir, path)
        if err := os.WriteFile(path, []byte(raw), 0600); err != nil { t.Fatal(err) }
        if inspect(path, filepath.Base(path)) == nil {
            t.Errorf("residual accepted in %s", filepath.Base(path))
        }
    }
    raw := "<html>\n<span>Set-Cookie</span>: IAS_SENTINEL_CUSTOM_HTML\n</html>"
    result, valid := sanitizeHTML(raw)
    if !valid || strings.Contains(result, "IAS_SENTINEL") || !strings.Contains(result, "<html>\n<span>[REDACTED]</span>\n</html>") {
        t.Fatal("HTML redaction did not retain structure")
    }
}

func TestChangedChecksum(t *testing.T) {
    dir := t.TempDir()
    data := []byte("original\n")
    sums := []byte(fmt.Sprintf("%s  race-report.txt\n", digest(data)))
    artifact := filepath.Join(dir, "race-report.txt")
    if err := os.WriteFile(artifact, data, 0600); err != nil { t.Fatal(err) }
    if err := os.WriteFile(filepath.Join(dir, "SHA256SUMS"), sums, 0600); err != nil { t.Fatal(err) }
    if err := verify(dir, sums); err != nil { t.Fatal(err) }
    if err := os.WriteFile(artifact, []byte("altered\n"), 0600); err != nil { t.Fatal(err) }
    if verify(dir, sums) == nil { t.Fatal("changed artifact was accepted") }
}
GO
(cd "$temp/go" && GO111MODULE=off GOFLAGS= GOTOOLCHAIN=local go test -v .)
pass 'EVD-08 future required producer status and blocking precedence'
pass 'EVD-11 altered artifact rejected by staging verification'

CASE=secrets run_evidence secrets 0 unit "$temp/output/secrets"
grep -q 'ordinary output' "$temp/output/secrets/test-results.json" || fail EVD-09
grep -q '\[REDACTED\]' "$temp/output/secrets/race-report.txt" || fail EVD-09
if grep -rE 'fixture-(auth|cookie|set-cookie|us|pw|pass|digest|secret|pem-body|json-secret|stderr-secret)|synthetic-test-password|IAS_SENTINEL_' "$temp/output/secrets"; then
    fail EVD-09
fi
CASE=stderr_race run_evidence stderr_race 3 unit "$temp/output/stderr_race"
grep -q '"race_detected": true' "$temp/output/stderr_race/manifest.json" || fail EVD-03
pass 'EVD-09 JSONL and stderr sanitized, encoded residues in all formats rejected'

old=$(sha256sum "$temp/output/optional/SHA256SUMS")
run_evidence collision 2 unit "$temp/output/optional"
[ "$(sha256sum "$temp/output/optional/SHA256SUMS")" = "$old" ] || fail EVD-10
ln -s "$temp/output/optional" "$temp/link"
run_evidence symlink 2 unit "$temp/link"
run_evidence symlink_parent 2 unit "$temp/link/child"
mkdir "$temp/output/empty"
run_evidence empty 0 unit "$temp/output/empty"
pass 'EVD-10 nonempty and symlink targets rejected, owned empty directory supported'

mkdir "$temp/readonly"
chmod 500 "$temp/readonly"
run_evidence permission 5 unit "$temp/readonly/package"
chmod 700 "$temp/readonly"
real_mv=$(command -v mv)
export REAL_MV="$real_mv"
cat > "$temp/bin/mv" <<'FIXTURE'
#!/bin/sh
case "${CASE-}" in
    disk) exit 1 ;;
    tamper)
        "$REAL_MV" "$@" || exit
        shift 3
        printf '%s\n' 'tampered after promotion' >> "$2/race-report.txt"
        ;;
    concurrent_collision)
        shift 3
        mkdir "$2"
        printf '%s\n' 'competing package' > "$2/keep"
        "$REAL_MV" -n -T -- "$1" "$2"
        ;;
    *) exec "$REAL_MV" "$@" ;;
esac
FIXTURE
chmod 700 "$temp/bin/mv"
PATH="$temp/bin:$PATH" CASE=disk run_evidence disk 5 unit "$temp/output/disk"
PATH="$temp/bin:$PATH" CASE=tamper run_evidence tamper 5 unit "$temp/output/tamper"
PATH="$temp/bin:$PATH" CASE=concurrent_collision run_evidence concurrent_collision 5 unit "$temp/output/competing"
grep -qx 'competing package' "$temp/output/competing/keep" || fail EVD-10
[ ! -e "$temp/output/disk" ] && [ ! -e "$temp/output/tamper" ] || fail EVD-11

CASE=interrupt READY="$temp/ready" sh scripts/evidence.sh unit "$temp/output/interrupted" > "$temp/signal.stdout" 2> "$temp/signal.stderr" &
pid=$!
tries=0
while [ ! -f "$temp/ready" ] && kill -0 "$pid" 2>/dev/null && [ "$tries" -lt 100 ]; do
    sleep 0.1
    tries=$((tries + 1))
done
[ -f "$temp/ready" ] || fail 'interruption fixture never started'
kill -s TERM "$pid"
observed=0
wait "$pid" || observed=$?
[ "$observed" -eq 5 ] && [ ! -e "$temp/output/interrupted" ] || fail EVD-12
[ -z "$(find "$temp/worker" "$temp/output" -maxdepth 1 -name '.ias-evidence-*' -print -quit)" ] || fail 'private stage left after failures'
CASE=cleanup run_evidence cleanup 5 unit "$temp/output/cleanup"
grep -q 'private staging cleanup failed' "$temp/cleanup.stderr" || fail EVD-12
[ ! -e "$temp/output/cleanup" ] || fail EVD-12
blocked=$(find "$temp/output" -maxdepth 2 -name blocked -type d -print)
[ -n "$blocked" ] || fail EVD-12
chmod 700 "$blocked"
rm -- "$blocked/owned"
rmdir -- "$blocked" "${blocked%/*}"
pass 'EVD-12 filesystem errors, competing writer, TERM and cleanup checked'

grep -q '"dirty_worktree": true' "$temp/output/optional/manifest.json" || fail EVD-13
CASE=mutate run_evidence mutate 4 unit "$temp/output/mutated"
grep -q 'git=invalid' "$temp/mutate.stderr" || fail EVD-13
[ ! -e "$temp/output/mutated" ] || fail EVD-13
cp "$root/scripts/evidence.sh" scripts/evidence.sh
head_before=$(git rev-parse HEAD)
head_target=$(git rev-parse --verify HEAD^)
[ "$head_before" = "$baseline" ] && [ "$head_target" != "$head_before" ] ||
    fail 'EVD-13 invalid initial HEAD or target'
CASE=move_head EVD13_HEAD_BEFORE="$head_before" EVD13_HEAD_TARGET="$head_target" \
    run_evidence move_head 4 unit "$temp/output/moved_head"
head_after=$(git rev-parse HEAD)
[ "$head_after" = "$head_target" ] && [ "$head_after" != "$head_before" ] ||
    fail 'EVD-13 detached HEAD did not move to the target'
for diagnostic in 'suite=unit harness_exit_code=0 race_detected=false status=passed' \
    'unit_jsonl=passed' 'unit_coverage=passed' 'git=invalid'; do
    grep -Fxq "$diagnostic" "$temp/move_head.stderr" || fail "EVD-13 missing: $diagnostic"
done
[ ! -e "$temp/output/moved_head" ] && [ ! -L "$temp/output/moved_head" ] &&
    [ ! -s "$temp/move_head.stdout" ] || fail 'EVD-13 invalid package was published'
printf 'EVD-13 head_before=%s head_after=%s harness_exit=0 JSONL=passed coverage=passed git=invalid evidence_exit=4 published=false\n' \
    "$head_before" "$head_after"
git update-ref --no-deref HEAD "$head_before" "$head_after"
pass 'EVD-13 dirty baseline disclosed, untracked mutation and moved HEAD rejected'

# Capture the legacy command unchanged at its original repository-relative path.
# The wrapper below checks exact argv and allows deterministic failure injection.
real_go=$(command -v go)
export REAL_GO="$real_go"
cat > "$temp/bin/go" <<'FIXTURE'
#!/bin/sh
if [ "$1" != test ]; then exec "$REAL_GO" "$@"; fi
printf '%s\n' "$@" | sed 's@^-coverprofile=.*@-coverprofile=<private>/coverage.out@' > "$ARGV"
profile=${4#-coverprofile=}
printf '%s\n' 'go fixture stdout'
printf '%s\n' 'go fixture stderr' >&2
[ "${CASE-}" = missing_export ] || printf 'mode: atomic\nexample.go:1.1,1.2 1 0\n' > "$profile"
exit "${GO_EXIT:-0}"
FIXTURE
cat > "$temp/bin/docker" <<'FIXTURE'
#!/bin/sh
exit 0
FIXTURE
chmod 700 "$temp/bin/go" "$temp/bin/docker"
export PATH="$temp/bin:$PATH"
unset IAS_TEST_COVERPROFILE
for suite in unit integration; do
    cp "$temp/legacy-test.sh" scripts/test.sh
    ARGV="$temp/legacy.$suite.argv" sh scripts/test.sh "$suite" > "$temp/legacy.stdout" 2> "$temp/legacy.stderr"
    cp "$temp/current-test.sh" scripts/test.sh
    ARGV="$temp/current.$suite.argv" sh scripts/test.sh "$suite" > "$temp/current.stdout" 2> "$temp/current.stderr"
    cmp "$temp/legacy.$suite.argv" "$temp/current.$suite.argv"
    cmp "$temp/legacy.stdout" "$temp/current.stdout"
    cmp "$temp/legacy.stderr" "$temp/current.stderr"
    ARGV="$temp/export.$suite.argv" IAS_TEST_COVERPROFILE="$temp/output/$suite.out" sh scripts/test.sh "$suite" > "$temp/export.stdout" 2> "$temp/export.stderr"
    cmp "$temp/current.$suite.argv" "$temp/export.$suite.argv"
    cmp "$temp/current.stdout" "$temp/export.stdout"
    cmp "$temp/current.stderr" "$temp/export.stderr"
    grep -qx 'mode: atomic' "$temp/output/$suite.out" || fail EVD-14
done
observed=0
CASE=missing_export GO_EXIT=7 ARGV="$temp/fail.argv" IAS_TEST_COVERPROFILE="$temp/output/absent.out" sh scripts/test.sh unit > "$temp/export-fail.stdout" 2> "$temp/export-fail.stderr" || observed=$?
[ "$observed" = 7 ] && grep -q 'coverage export failed' "$temp/export-fail.stderr" || fail EVD-14
observed=0
CASE=missing_export ARGV="$temp/fail.argv" IAS_TEST_COVERPROFILE="$temp/output/absent.out" sh scripts/test.sh unit > "$temp/export-fail.stdout" 2> "$temp/export-fail.stderr" || observed=$?
[ "$observed" = 2 ] || fail EVD-14
observed=0
IAS_TEST_COVERPROFILE="$temp/output/unit.out" sh scripts/test.sh unit > "$temp/collision.stdout" 2> "$temp/collision.stderr" || observed=$?
[ "$observed" = 2 ] && grep -q 'already exists' "$temp/collision.stderr" || fail EVD-14
grep -qx 'mode: atomic' "$temp/output/unit.out" || fail EVD-14
[ -z "$(find "$temp/worker" -name 'ias-test.*' -print -quit)" ] || fail 'harness private profile was not cleaned'
pass 'EVD-14 both modes preserve argv/stdout/stderr, coverage opt-in and failure precedence'
