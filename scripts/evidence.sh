#!/bin/sh
set -eu
umask 077

preflight() {
    printf '%s\n' "$1" >&2
    exit 2
}

case "$#:${1-}" in
    1:unit|1:integration|1:all|2:unit|2:integration|2:all) ;;
    *) preflight 'usage: sh scripts/evidence.sh unit|integration|all [output_directory]' ;;
esac
[ "$#" -eq 1 ] || [ -n "$2" ] || preflight 'empty output directory'
for tool in go git mktemp mv stat id cat; do
    command -v "$tool" >/dev/null 2>&1 || preflight "required command unavailable: $tool"
done
root=$(CDPATH= cd -P -- "$(dirname -- "$0")/.." && pwd -P) || preflight 'invalid module root'
[ "$(pwd -P)" = "$root" ] || preflight 'run scripts/evidence.sh from the IAS module root'

# The evidence run uses the harness flags and the actual checkout identity.
unset GIT_DIR GIT_WORK_TREE GIT_INDEX_FILE GIT_COMMON_DIR
export GOTOOLCHAIN=local GOWORK=off GOENV=off GOFLAGS= GORACE= GIT_OPTIONAL_LOCKS=0
version=$(go version 2>/dev/null) || preflight 'go version failed'
case "$version" in
    'go version go1.27.3 linux/'*) ;;
    *) preflight 'Go 1.27.3 on Linux is required' ;;
esac

temp_parent=${TMPDIR:-/tmp}
[ "$(CDPATH= cd -P -- "$temp_parent" 2>/dev/null && pwd -P)" = "$temp_parent" ] ||
    preflight 'TMPDIR must be an absolute canonical directory'
case "$temp_parent/" in
    "$root/"*) preflight 'TMPDIR must be outside the working tree' ;;
esac
trusted_uid=$(stat -c '%u' /) || preflight 'cannot identify temporary directory owner'
current_uid=$(id -u)
ancestor=$temp_parent
while :; do
    metadata=$(stat -c '%u %a' -- "$ancestor") || preflight 'cannot inspect temporary directory'
    owner=${metadata% *}
    permissions=0${metadata#* }
    if { [ "$owner" != "$current_uid" ] && [ "$owner" != "$trusted_uid" ]; } ||
        { [ "$((permissions & 022))" -ne 0 ] && [ "$((permissions & 01000))" -eq 0 ]; }; then
        preflight 'temporary directory has an unsafe ancestor'
    fi
    [ "$ancestor" != / ] || break
    ancestor=${ancestor%/*}
    ancestor=${ancestor:-/}
done
helper=$(mktemp -d "${temp_parent%/}/ias-evidence-tool.XXXXXXXXXX") || exit 5
child=
cleanup() {
    status=$?
    trap - 0
    trap '' HUP INT TERM
    if [ ! -e "$helper" ] && [ ! -L "$helper" ]; then
        exit "$status"
    fi
    if [ -L "$helper" ] || [ -L "$helper/.owner" ] ||
        [ "$(cat "$helper/.owner")" != "$$" ] ||
        ! rm -f -- "$helper/main.go" "$helper/evidence" "$helper/.owner" || ! rmdir -- "$helper"; then
        printf '%s\n' 'evidence helper cleanup failed' >&2
        status=5
    fi
    exit "$status"
}
interrupt() {
    trap '' HUP INT TERM
    if [ -n "$child" ]; then
        kill -s TERM "$child" 2>/dev/null || :
        wait "$child" || :
    fi
    exit 5
}
trap cleanup 0
trap interrupt HUP INT TERM
printf '%s\n' "$$" > "$helper/.owner" || exit 5
cat > "$helper/main.go" <<'GO' || exit 5
package main

import (
	"bufio"
	"bytes"
	"context"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"errors"
	"fmt"
	"html"
	"io"
	"io/fs"
	"os"
	"os/exec"
	"os/signal"
	"path/filepath"
	"regexp"
	"strconv"
	"strings"
	"syscall"
	"time"
	"unicode/utf8"
)

const task = "IAS-BL-F00-004"
const module = "github.com/luishenriqs/identity-and-access-server"
const redacted = "[REDACTED]"

type run struct {
	Suite    string   `json:"suite"`
	Command  []string `json:"command"`
	ExitCode int      `json:"exit_code"`
	Race     bool     `json:"race_detected"`
	Status   string   `json:"status"`
}

type artifact struct {
	Path     string `json:"path"`
	Producer string `json:"producer"`
	Format   string `json:"format"`
	Size     int64  `json:"size_bytes"`
	Digest   string `json:"sha256"`
	Status   string `json:"status"`
}

type producer struct {
	Required bool   `json:"producer_required"`
	Status   string `json:"status"`
	Reason   string `json:"reason"`
	Phase    string `json:"target_phase"`
}

type manifest struct {
	Version     int                 `json:"schema_version"`
	Task        string              `json:"task_id"`
	ID          string              `json:"run_id"`
	Mode        string              `json:"mode"`
	Canonical   string              `json:"canonical_suite"`
	Commit      string              `json:"commit_sha"`
	Branch      string              `json:"branch"`
	Dirty       bool                `json:"dirty_worktree"`
	Before      string              `json:"worktree_fingerprint_before"`
	After       string              `json:"worktree_fingerprint_after"`
	Started     string              `json:"started_at_utc"`
	Finished    string              `json:"finished_at_utc"`
	Environment map[string]string   `json:"environment"`
	Commands    [][]string          `json:"commands"`
	Runs        []run               `json:"runs"`
	Artifacts   []artifact          `json:"artifacts"`
	Optional    map[string]producer `json:"optional_producers"`
	Checks      map[string]string   `json:"checks"`
	Overall     string              `json:"overall_result"`
}

func producerStatus(required, executed, valid bool, exitCode int) string {
	switch {
	case !required:
		return "not_applicable"
	case !executed:
		return "not_run"
	case !valid:
		return "invalid"
	case exitCode != 0:
		return "failed"
	default:
		return "passed"
	}
}

func optionalExit(p producer) int {
	switch p.Status {
	case "passed":
		return 0
	case "not_applicable":
		if !p.Required {
			return 0
		}
		return 4
	case "failed":
		return 3
	default:
		return 4
	}
}

func now() string { return time.Now().UTC().Format(time.RFC3339Nano) }

func command(ctx context.Context, argv ...string) *exec.Cmd {
	cmd := exec.CommandContext(ctx, argv[0], argv[1:]...)
	cmd.SysProcAttr = &syscall.SysProcAttr{Setpgid: true}
	cmd.Cancel = func() error {
		err := syscall.Kill(-cmd.Process.Pid, syscall.SIGTERM)
		if errors.Is(err, syscall.ESRCH) {
			return os.ErrProcessDone
		}
		return err
	}
	cmd.WaitDelay = 5 * time.Second
	return cmd
}

func output(ctx context.Context, argv ...string) ([]byte, error) {
	return command(ctx, argv...).Output()
}

func digest(data []byte) string { return fmt.Sprintf("%x", sha256.Sum256(data)) }

func fileDigest(path string) (string, error) {
	f, err := os.Open(path)
	if err != nil {
		return "", err
	}
	defer f.Close()
	h := sha256.New()
	if _, err := io.Copy(h, f); err != nil {
		return "", err
	}
	return hex.EncodeToString(h.Sum(nil)), nil
}

func fingerprint(ctx context.Context) (head, branch, fingerprint string, dirty bool, err error) {
	commit, err := output(ctx, "git", "rev-parse", "HEAD")
	if err != nil {
		return "", "", "", false, err
	}
	ref, err := output(ctx, "git", "rev-parse", "--abbrev-ref", "HEAD")
	if err != nil {
		return "", "", "", false, err
	}
	status, err := output(ctx, "git", "status", "--porcelain=v1", "-z", "-uall")
	if err != nil {
		return "", "", "", false, err
	}
	diff, err := output(ctx, "git", "diff", "HEAD", "--binary", "--no-ext-diff", "--no-textconv")
	if err != nil {
		return "", "", "", false, err
	}
	untracked, err := output(ctx, "git", "ls-files", "--others", "--exclude-standard", "-z")
	if err != nil {
		return "", "", "", false, err
	}
	h := sha256.New()
	fmt.Fprintf(h, "%s%s%s%s", commit, ref, digest(status), digest(diff))
	// Porcelain identifies untracked paths but cannot detect edits to their contents.
	for path := range strings.SplitSeq(string(untracked), "\x00") {
		if path == "" {
			continue
		}
		info, readErr := os.Lstat(path)
		if readErr != nil {
			return "", "", "", false, readErr
		}
		var sum string
		switch {
		case info.Mode().IsRegular():
			sum, readErr = fileDigest(path)
		case info.Mode()&os.ModeSymlink != 0:
			var target string
			target, readErr = os.Readlink(path)
			sum = digest([]byte(target))
		default:
			readErr = errors.New("unexpected Git file type")
		}
		if readErr != nil {
			return "", "", "", false, readErr
		}
		fmt.Fprintf(h, "%s\x00%o\x00%s", path, info.Mode(), sum)
	}
	return strings.TrimSpace(string(commit)), strings.TrimSpace(string(ref)), hex.EncodeToString(h.Sum(nil)), len(status) != 0, nil
}

var sensitive = regexp.MustCompile("(?i)" +
	`(?:postgres(?:ql)?|https?|redis)://[^/\s<>"']+@|` +
	`\b(?:authorization|set-cookie|cookie)\s*["']?\s*[:=]|\bbearer\s+\S+|` +
	`\b(?:[a-z0-9_-]*(?:password|passwd|secret|token|api[_-]?key|private[_-]?key|hmac[_-]?key)|pwd|credentials?)\s*["']?\s*[:=]\s*\S+|` +
	`\beyJ[A-Za-z0-9_-]*\.[A-Za-z0-9_-]+\.[A-Za-z0-9_-]+|` +
	`\$argon2id\$|synthetic-test-password|IAS_SENTINEL_[a-z0-9_]+|-----[a-z ]*PRIVATE KEY-----`)
var pemBegin = regexp.MustCompile(`(?i)-----BEGIN [A-Z ]*PRIVATE KEY-----`)
var pemEnd = regexp.MustCompile(`(?i)-----END [A-Z ]*PRIVATE KEY-----`)
var sensitiveKey = regexp.MustCompile(`(?i)(?:password|passwd|secret|token|api[_-]?key|private[_-]?key|hmac[_-]?key|authorization|cookie|credentials?)$`)

var percentEncoded = regexp.MustCompile(`%[a-fA-F0-9]{2}`)

func normalized(s string) string {
	return percentEncoded.ReplaceAllStringFunc(html.UnescapeString(s), func(escaped string) string {
		b, _ := strconv.ParseUint(escaped[1:], 16, 8)
		return string([]byte{byte(b)})
	})
}

type redactor struct{ inPEM bool }

func (r *redactor) text(s string) string {
	var b strings.Builder
	for line := range strings.SplitAfterSeq(s, "\n") {
		if line == "" {
			continue
		}
		check := normalized(line)
		if pemBegin.MatchString(check) {
			r.inPEM = true
		}
		if r.inPEM || sensitive.MatchString(check) {
			b.WriteString(redacted)
			if strings.HasSuffix(line, "\n") {
				b.WriteByte('\n')
			}
		} else {
			b.WriteString(line)
		}
		if pemEnd.MatchString(check) {
			r.inPEM = false
		}
	}
	return b.String()
}

var htmlTag = regexp.MustCompile(`</?[a-zA-Z][^<>]*>`)

func sanitizeHTML(raw string) (string, bool) {
	var r redactor
	var clean strings.Builder
	for line := range strings.SplitAfterSeq(raw, "\n") {
		text := htmlTag.ReplaceAllString(line, "")
		if r.text(text) == text {
			clean.WriteString(line)
			continue
		}
		// Retain the Go cover template's spans and other markup around source text.
		first := true
		start := 0
		for _, tag := range htmlTag.FindAllStringIndex(line, -1) {
			if first && strings.TrimSpace(line[start:tag[0]]) != "" {
				clean.WriteString(redacted)
				first = false
			}
			clean.WriteString(line[tag[0]:tag[1]])
			start = tag[1]
		}
		if first {
			clean.WriteString(redacted)
		}
		if strings.HasSuffix(line, "\n") {
			clean.WriteByte('\n')
		}
	}
	return clean.String(), !r.inPEM
}

func (r *redactor) structured(value any) any {
	switch value := value.(type) {
	case string:
		return r.text(value)
	case []any:
		for i, item := range value {
			value[i] = r.structured(item)
		}
	case map[string]any:
		// Output is sanitized first so a PEM split across events cannot alter metadata.
		if output, ok := value["Output"].(string); ok {
			value["Output"] = r.text(output)
		}
		for key, item := range value {
			if key == "Output" {
				continue
			}
			if sensitiveKey.MatchString(key) {
				value[key] = redacted
			} else {
				var other redactor
				value[key] = other.structured(item)
			}
		}
	}
	return value
}

func residual(value any) bool {
	switch value := value.(type) {
	case string:
		return sensitive.MatchString(normalized(value))
	case []any:
		for _, item := range value {
			if residual(item) {
				return true
			}
		}
	case map[string]any:
		for key, item := range value {
			if sensitive.MatchString(normalized(key)) ||
				(sensitiveKey.MatchString(key) && item != redacted) || residual(item) {
				return true
			}
		}
	}
	return false
}

type packageState struct {
	started     bool
	terminal    string
	buildFailed bool
	active      map[string]bool
}

func parseStream(data []byte, packages map[string]bool) (clean, logs []byte, failed bool, err error) {
	if len(data) == 0 || data[len(data)-1] != '\n' || !utf8.Valid(data) {
		return nil, nil, false, errors.New("empty or truncated JSONL")
	}
	var sanitized, report bytes.Buffer
	encoder := json.NewEncoder(&sanitized)
	var redact redactor
	state := make(map[string]*packageState)
	for line := range bytes.SplitSeq(data[:len(data)-1], []byte{'\n'}) {
		var event map[string]any
		decoder := json.NewDecoder(bytes.NewReader(line))
		decoder.UseNumber()
		if !json.Valid(line) || decoder.Decode(&event) != nil || event == nil {
			return nil, nil, false, errors.New("malformed JSONL event")
		}
		action, _ := event["Action"].(string)
		pkg, _ := event["Package"].(string)
		test, _ := event["Test"].(string)
		var outputText string
		if action == "build-output" || action == "build-fail" {
			pkg, _ = event["ImportPath"].(string)
		}
		if pkg == "" || !packages[pkg] {
			// Dependency build diagnostics may name a dependency rather than a suite package.
			if pkg == "" || (action != "build-output" && action != "build-fail") {
				return nil, nil, false, errors.New("unexpected event package")
			}
		}
		p := state[pkg]
		if p == nil {
			p = &packageState{active: make(map[string]bool)}
			state[pkg] = p
		}
		switch action {
		case "build-output", "output":
			outputText, _ = event["Output"].(string)
			if outputText == "" || (action == "output" && p.terminal != "") {
				return nil, nil, false, errors.New("invalid output event")
			}
		case "build-fail":
			p.buildFailed = true
			failed = true
		case "start":
			if test != "" || p.started || p.terminal != "" {
				return nil, nil, false, errors.New("invalid package start")
			}
			p.started = true
		case "run", "pause", "cont":
			if !p.started || p.terminal != "" || test == "" ||
				(action != "run" && !p.active[test]) || (action == "run" && p.active[test]) {
				return nil, nil, false, errors.New("invalid test lifecycle")
			}
			p.active[test] = true
		case "bench":
			if !p.started || p.terminal != "" || test == "" {
				return nil, nil, false, errors.New("invalid benchmark event")
			}
			delete(p.active, test)
		case "pass", "fail", "skip":
			if p.terminal != "" || (!p.started && action != "fail") {
				return nil, nil, false, errors.New("invalid terminal event")
			}
			if test == "" {
				if len(p.active) != 0 && action != "fail" {
					return nil, nil, false, errors.New("package ended with open tests")
				}
				if !p.started {
					if build := state[fmt.Sprint(event["FailedBuild"])]; !p.buildFailed && (build == nil || !build.buildFailed) {
						return nil, nil, false, errors.New("package failure lacks build evidence")
					}
				}
				p.terminal = action
			} else {
				if !p.active[test] {
					return nil, nil, false, errors.New("terminal event without test start")
				}
				delete(p.active, test)
			}
			failed = failed || action == "fail"
		default:
			return nil, nil, false, errors.New("unknown Go event action")
		}
		if event["Package"] != nil && sensitive.MatchString(normalized(fmt.Sprint(event["Package"]))) {
			return nil, nil, false, errors.New("sensitive package identity")
		}
		redact.structured(event)
		if outputText != "" {
			report.WriteString(event["Output"].(string))
		}
		if err := encoder.Encode(event); err != nil {
			return nil, nil, false, err
		}
	}
	for pkg := range packages {
		p := state[pkg]
		if p == nil || (p.terminal == "" && (!p.buildFailed || p.started)) {
			return nil, nil, false, errors.New("Go package inventory did not close")
		}
	}
	if redact.inPEM {
		return nil, nil, false, errors.New("unterminated private key")
	}
	return sanitized.Bytes(), report.Bytes(), failed, nil
}

var profileRow = regexp.MustCompile(`^([^[:space:]]+):([1-9][0-9]*)\.([1-9][0-9]*),([1-9][0-9]*)\.([1-9][0-9]*) ([0-9]+) ([0-9]+)$`)

func validateProfile(raw []byte, packages map[string]bool) bool {
	if !bytes.HasPrefix(raw, []byte("mode: atomic\n")) || !bytes.HasSuffix(raw, []byte("\n")) {
		return false
	}
	rows := bytes.Split(bytes.TrimSuffix(raw, []byte("\n")), []byte("\n"))
	if len(rows) < 2 {
		return false
	}
	for _, row := range rows[1:] {
		fields := profileRow.FindSubmatch(row)
		if fields == nil || !packages[filepath.ToSlash(filepath.Dir(string(fields[1])))] {
			return false
		}
		for _, field := range fields[2:] {
			if _, err := strconv.ParseInt(string(field), 10, 0); err != nil {
				return false
			}
		}
	}
	return true
}

func safeParent(path string) bool {
	canonical, err := filepath.EvalSymlinks(path)
	if err != nil || canonical != path {
		return false
	}
	root, err := os.Stat("/")
	if err != nil {
		return false
	}
	rootUID := root.Sys().(*syscall.Stat_t).Uid
	for {
		info, err := os.Stat(path)
		if err != nil || !info.IsDir() {
			return false
		}
		owner := info.Sys().(*syscall.Stat_t).Uid
		if owner != uint32(os.Geteuid()) && owner != rootUID ||
			(info.Mode().Perm()&0022 != 0 && info.Mode()&os.ModeSticky == 0) {
			return false
		}
		next := filepath.Dir(path)
		if next == path {
			return true
		}
		path = next
	}
}

func inTree(path, root string) bool {
	return path == root || strings.HasPrefix(path, root+string(os.PathSeparator))
}

func destination(root, raw string) (string, fs.FileInfo, error) {
	absolute, err := filepath.Abs(raw)
	if err != nil || absolute == "/" || filepath.Clean(raw) != raw ||
		inTree(absolute, root) || !safeParent(filepath.Dir(absolute)) {
		return "", nil, errors.New("destination must be canonical, outside the working tree and under a safe parent")
	}
	info, err := os.Lstat(absolute)
	if errors.Is(err, fs.ErrNotExist) {
		return absolute, nil, nil
	}
	if err != nil || !info.IsDir() || info.Sys().(*syscall.Stat_t).Uid != uint32(os.Geteuid()) ||
		info.Mode().Perm()&0022 != 0 {
		return "", nil, errors.New("unsafe destination or existing non-directory")
	}
	entries, err := os.ReadDir(absolute)
	if err != nil || len(entries) != 0 {
		return "", nil, errors.New("destination is not empty")
	}
	return absolute, info, nil
}

func suiteCommand(suite string) []string {
	return []string{"sh", "scripts/test.sh", suite}
}

func testCommand(suite string) []string {
	argv := []string{"env", "GOFLAGS=-count=1", "go", "test", "-race", "-json", "-coverprofile=<private>/coverage.out"}
	if suite == "integration" {
		argv = append(argv, "-tags=integration")
	}
	return append(argv, "./...")
}

func listCommand(suite string) []string {
	argv := []string{"go", "list", "-e"}
	if suite == "integration" {
		argv = append(argv, "-tags=integration")
	}
	return append(argv, "./...")
}

func runSuite(ctx context.Context, suite, dir string) (r run, checks map[string]string, code int) {
	r = run{Suite: suite, Command: suiteCommand(suite), ExitCode: -1, Status: "not_run"}
	checks = make(map[string]string)
	if err := os.MkdirAll(dir, 0700); err != nil {
		return r, checks, 5
	}
	expected, err := output(ctx, listCommand(suite)...)
	if err != nil || len(bytes.Fields(expected)) == 0 {
		return r, checks, 2
	}
	packages := make(map[string]bool)
	for _, item := range bytes.Fields(expected) {
		pkg := string(item)
		if pkg != module && !strings.HasPrefix(pkg, module+"/") {
			fmt.Fprintf(os.Stderr, "suite=%s Go package discovery failed\n", suite)
			return r, checks, 2
		}
		packages[pkg] = true
	}
	profile := filepath.Join(dir, "coverage.out")
	cmd := command(ctx, r.Command...)
	cmd.Env = append(os.Environ(), "GOFLAGS=-count=1", "IAS_TEST_COVERPROFILE="+profile)
	var stderr bytes.Buffer
	cmd.Stderr = &stderr
	stdout, err := cmd.Output()
	if cmd.ProcessState == nil {
		return r, checks, 2
	}
	r.ExitCode = cmd.ProcessState.ExitCode()
	if ctx.Err() != nil || r.ExitCode < 0 || r.ExitCode == 129 || r.ExitCode == 130 || r.ExitCode == 143 {
		r.Status = "invalid"
		return r, checks, 5
	}
	r.Race = bytes.Contains(stdout, []byte("WARNING: DATA RACE")) ||
		bytes.Contains(stderr.Bytes(), []byte("WARNING: DATA RACE"))
	if r.ExitCode == 2 && len(stdout) == 0 && !r.Race {
		if bytes.Contains(stderr.Bytes(), []byte("Docker Engine unavailable for integration tests")) {
			fmt.Fprintln(os.Stderr, "Docker Engine unavailable for integration tests")
		}
		return r, checks, 2
	}

	r.Status = "invalid"
	cleaned, events, suiteFailed, parseErr := parseStream(stdout, packages)
	// Preserve a detected race independently of the process status.
	if parseErr != nil || (r.ExitCode == 0 && suiteFailed && !r.Race) ||
		(r.ExitCode == 1 && !suiteFailed && !r.Race) || r.ExitCode > 2 {
		checks["jsonl"] = "invalid"
		if parseErr != nil {
			fmt.Fprintf(os.Stderr, "suite=%s JSONL: %s\n", suite, parseErr)
		} else {
			fmt.Fprintf(os.Stderr, "suite=%s JSONL disagrees with harness exit code\n", suite)
		}
		return r, checks, 4
	}
	checks["jsonl"] = "passed"
	checks["completeness"] = "passed"
	if r.ExitCode == 2 {
		if bytes.Contains(stderr.Bytes(), []byte("could not clean the private coverage directory")) {
			return r, checks, 5
		}
		return r, checks, 4
	}
	info, err := os.Lstat(profile)
	if err != nil || !info.Mode().IsRegular() || info.Size() == 0 {
		checks["coverage"] = "invalid"
		return r, checks, 4
	}
	raw, err := os.ReadFile(profile)
	if err != nil || !validateProfile(raw, packages) || inspect(profile, "coverage.out") != nil {
		checks["coverage"] = "invalid"
		return r, checks, 4
	}
	htmlPath := filepath.Join(dir, "coverage.html")
	if _, err := output(ctx, "go", "tool", "cover", "-html="+profile, "-o", htmlPath); err != nil {
		checks["coverage"] = "invalid"
		return r, checks, 4
	}
	rawHTML, err := os.ReadFile(htmlPath)
	if err != nil || !bytes.Contains(rawHTML, []byte("</html>")) {
		checks["coverage"] = "invalid"
		return r, checks, 4
	}
	var errRedactor redactor
	cleanHTML, htmlValid := sanitizeHTML(string(rawHTML))
	if !htmlValid || !strings.Contains(cleanHTML, "</html>") ||
		!strings.Contains(cleanHTML, "<html>") || !strings.Contains(cleanHTML, "<body>") {
		return r, checks, 4
	}
	cleanErr := errRedactor.text(stderr.String())
	if errRedactor.inPEM {
		return r, checks, 4
	}
	checks["coverage"] = "passed"
	r.Status = "passed"
	if suiteFailed || r.ExitCode != 0 || r.Race {
		r.Status = "failed"
		code = 3
	}
	var reportRedactor redactor
	report := fmt.Sprintf("suite: %s\ncommand: %s\npackages: %s\nexit_code: %d\nresult: %s\nrace_detected: %t\n--- go test output and build diagnostics ---\n%s\n--- stderr ---\n%s",
		suite, strings.Join(testCommand(suite), " "), strings.Join(strings.Fields(string(expected)), " "), r.ExitCode, r.Status, r.Race, events, cleanErr)
	if r.Race && !strings.Contains(report, "WARNING: DATA RACE") {
		report += "\nWARNING: DATA RACE (detected before redaction)\n"
	}
	for name, content := range map[string][]byte{
		"test-results.json": cleaned,
		"coverage.html":     []byte(cleanHTML),
		"race-report.txt":   []byte(reportRedactor.text(report)),
	} {
		if err := os.WriteFile(filepath.Join(dir, name), content, 0600); err != nil {
			return r, checks, 5
		}
	}
	return r, checks, code
}

func inspect(path, rel string) error {
	raw, err := os.ReadFile(path)
	if err != nil {
		return err
	}
	if len(raw) == 0 || !utf8.Valid(raw) || sensitive.MatchString(normalized(rel)) {
		return errors.New("empty, non-text or sensitive evidence")
	}
	switch filepath.Base(rel) {
	case "manifest.json":
		var value any
		if json.Unmarshal(raw, &value) != nil || residual(value) {
			return errors.New("invalid public manifest")
		}
	case "test-results.json":
		scanner := bufio.NewReader(bytes.NewReader(raw))
		for {
			var value any
			line, err := scanner.ReadBytes('\n')
			if err == io.EOF && len(line) == 0 {
				break
			}
			if err != nil || json.Unmarshal(line, &value) != nil || residual(value) {
				return errors.New("invalid public JSONL")
			}
		}
	default:
		if sensitive.MatchString(normalized(string(raw))) ||
			(filepath.Base(rel) == "coverage.html" &&
				sensitive.MatchString(normalized(htmlTag.ReplaceAllString(string(raw), "")))) {
			return errors.New("sensitive evidence content")
		}
	}
	return nil
}

var formats = map[string]string{
	"test-results.json": "go-test-jsonl",
	"coverage.out":      "go-coverprofile-atomic",
	"coverage.html":     "html",
	"race-report.txt":   "text",
}

func inventory(dir, canonical string) ([]artifact, error) {
	var items []artifact
	err := filepath.WalkDir(dir, func(path string, entry fs.DirEntry, err error) error {
		if err != nil {
			return err
		}
		if entry.IsDir() {
			return nil
		}
		rel, err := filepath.Rel(dir, path)
		if err != nil {
			return err
		}
		format, known := formats[entry.Name()]
		if !known || !entry.Type().IsRegular() || inspect(path, rel) != nil {
			return errors.New("unexpected or unsanitized artifact")
		}
		sum, err := fileDigest(path)
		if err != nil {
			return err
		}
		info, err := entry.Info()
		if err != nil {
			return err
		}
		suite := canonical
		if parts := strings.Split(rel, "/"); len(parts) == 3 {
			suite = parts[1]
		}
		items = append(items, artifact{rel, suite, format, info.Size(), sum, "passed"})
		return nil
	})
	return items, err
}

func verify(dir string, sums []byte) error {
	path := filepath.Join(dir, "SHA256SUMS")
	data, err := os.ReadFile(path)
	if err != nil || !bytes.Equal(sums, data) {
		return errors.New("checksums changed")
	}
	count := 1
	for line := range strings.SplitSeq(strings.TrimSuffix(string(sums), "\n"), "\n") {
		expected, file, ok := strings.Cut(line, "  ")
		if !ok {
			return errors.New("invalid checksum entry")
		}
		path := filepath.Join(dir, file)
		info, err := os.Lstat(path)
		if err != nil || !info.Mode().IsRegular() || inspect(path, file) != nil {
			return errors.New("artifact no longer valid")
		}
		actual, err := fileDigest(path)
		if err != nil || actual != expected {
			return errors.New("artifact digest mismatch")
		}
		count++
	}
	if err := filepath.WalkDir(dir, func(_ string, d fs.DirEntry, err error) error {
		if err == nil && !d.IsDir() {
			count--
		}
		return err
	}); err != nil || count != 0 {
		return errors.New("package inventory changed")
	}
	return inspect(path, "SHA256SUMS")
}

var errManifest = errors.New("manifest contains invalid or sensitive content")

func writeManifest(dir string, m manifest) ([]byte, error) {
	data, err := json.MarshalIndent(m, "", "  ")
	if err != nil {
		return nil, err
	}
	data = append(data, '\n')
	path := filepath.Join(dir, "manifest.json")
	if err := os.WriteFile(path, data, 0600); err != nil {
		return nil, err
	}
	if err := inspect(path, "manifest.json"); err != nil {
		return nil, errManifest
	}
	var sums strings.Builder
	fmt.Fprintf(&sums, "%s  manifest.json\n", digest(data))
	for _, item := range m.Artifacts {
		fmt.Fprintf(&sums, "%s  %s\n", item.Digest, item.Path)
	}
	sumBytes := []byte(sums.String())
	return sumBytes, os.WriteFile(filepath.Join(dir, "SHA256SUMS"), sumBytes, 0600)
}

func environment(ctx context.Context, integration bool) (map[string]string, error) {
	argv := []string{"go", "env", "-json", "GOVERSION", "GOOS", "GOARCH", "CGO_ENABLED", "GOTOOLCHAIN"}
	data, err := output(ctx, argv...)
	var values map[string]string
	if err != nil || json.Unmarshal(data, &values) != nil || values["CGO_ENABLED"] != "1" {
		return nil, errors.New("Go environment preflight failed")
	}
	env := map[string]string{
		"go_version": values["GOVERSION"], "goos": values["GOOS"], "goarch": values["GOARCH"],
		"cgo_enabled": values["CGO_ENABLED"], "gotoolchain": values["GOTOOLCHAIN"],
	}
	if integration {
		probe, cancel := context.WithTimeout(ctx, 15*time.Second)
		defer cancel()
		if data, err := output(probe, "docker", "info", "--format", "{{.ServerVersion}}"); err == nil {
			env["docker_version"] = strings.TrimSpace(string(data))
		}
		if data, err := output(probe, "docker", "image", "inspect", "--format", "{{.Id}}", "postgres:16-alpine"); err == nil {
			env["postgres_image"] = "postgres:16-alpine " + strings.TrimSpace(string(data))
		}
	}
	return env, nil
}

func diagnostic(m manifest, code int, message string) {
	fmt.Fprintf(os.Stderr, "evidence: %s (exit_code=%d)\n", message, code)
	for _, r := range m.Runs {
		fmt.Fprintf(os.Stderr, "suite=%s harness_exit_code=%d race_detected=%t status=%s\n",
			r.Suite, r.ExitCode, r.Race, r.Status)
	}
	for _, key := range []string{"unit_jsonl", "unit_coverage", "integration_jsonl", "integration_coverage", "git", "sanitization", "integrity", "publication"} {
		if status, ok := m.Checks[key]; ok {
			fmt.Fprintf(os.Stderr, "%s=%s\n", key, status)
		}
	}
}

func owned(path string, original fs.FileInfo) bool {
	current, err := os.Lstat(path)
	return err == nil && current.IsDir() && os.SameFile(original, current)
}

func execute(ctx context.Context, mode, rawDest string) (result int) {
	started := now()
	root, err := os.Getwd()
	parent := os.TempDir()
	if err != nil || !safeParent(parent) || inTree(parent, root) {
		diagnostic(manifest{}, 2, "unsafe temporary directory")
		return 2
	}

	toplevel, err := output(ctx, "git", "rev-parse", "--show-toplevel")
	if err != nil || strings.TrimSuffix(string(toplevel), "\n") != root {
		diagnostic(manifest{}, 2, "expected Git checkout root")
		return 2
	}
	head, branch, before, dirty, err := fingerprint(ctx)
	if err != nil {
		diagnostic(manifest{}, 2, "could not read baseline")
		return 2
	}
	if sensitive.MatchString(normalized(branch)) {
		diagnostic(manifest{}, 4, "sensitive Git metadata")
		return 4
	}

	var final string
	var empty fs.FileInfo
	if rawDest != "" {
		final, empty, err = destination(root, rawDest)
		if err != nil {
			diagnostic(manifest{}, 2, err.Error())
			return 2
		}
		parent = filepath.Dir(final)
	}
	stage, err := os.MkdirTemp(parent, ".ias-evidence-")
	if err != nil {
		diagnostic(manifest{}, 5, "cannot create staging")
		return 5
	}
	stageInfo, err := os.Lstat(stage)
	if err != nil {
		return 5
	}
	defer func() {
		if stage == "" {
			return
		}
		if !owned(stage, stageInfo) || os.RemoveAll(stage) != nil {
			diagnostic(manifest{}, 5, "private staging cleanup failed")
			result = 5
		}
	}()
	runID := strings.TrimPrefix(filepath.Base(stage), ".ias-evidence-")
	marker := filepath.Join(stage, ".owner")
	if err := os.WriteFile(marker, []byte(runID), 0600); err != nil {
		diagnostic(manifest{}, 5, "cannot mark staging")
		return 5
	}
	if final == "" {
		final = filepath.Join(parent, "ias-evidence-"+runID)
	}

	env, err := environment(ctx, mode != "unit")
	if err != nil {
		diagnostic(manifest{}, 2, "Go environment unavailable")
		return 2
	}

	m := manifest{
		Version: 1, Task: task, ID: runID, Mode: mode, Canonical: mode,
		Commit: head, Branch: branch, Dirty: dirty, Before: before, Started: started, Environment: env,
		Checks: map[string]string{},
		Optional: map[string]producer{
			"openapi": {false, producerStatus(false, false, false, -1), "F00 has no HTTP contract test producer", "F11"},
			"load":    {false, producerStatus(false, false, false, -1), "F00 has no load test producer", "F11"},
		},
	}
	suites := []string{mode}
	if mode == "all" {
		m.Canonical = "integration"
		suites = []string{"unit", "integration"}
	}

	for _, suite := range suites {
		dir := stage
		if mode == "all" {
			dir = filepath.Join(stage, "runs", suite)
		}
		m.Commands = append(m.Commands, listCommand(suite), suiteCommand(suite), testCommand(suite))
		r, checks, code := runSuite(ctx, suite, dir)
		m.Runs = append(m.Runs, r)
		for check, status := range checks {
			m.Checks[suite+"_"+check] = status
		}
		if checks["coverage"] == "passed" {
			m.Commands = append(m.Commands, []string{"go", "tool", "cover", "-html=<private>/coverage.out", "-o", "<private>/coverage.html"})
		}
		result = max(result, code)
		if ctx.Err() != nil || code == 5 {
			break
		}
	}
	for _, p := range m.Optional {
		result = max(result, optionalExit(p))
	}
	afterHead, _, after, _, err := fingerprint(ctx)
	m.After = after
	if err != nil || before != after || head != afterHead {
		m.Checks["git"] = "invalid"
		result = max(result, 4)
	} else {
		m.Checks["git"] = "passed"
	}
	if ctx.Err() != nil {
		result = 5
	}
	if result == 2 || result >= 4 {
		diagnostic(m, result, "run incomplete or invalid")
		return result
	}

	if mode == "all" {
		for name := range formats {
			if err := os.Link(filepath.Join(stage, "runs", m.Canonical, name), filepath.Join(stage, name)); err != nil {
				diagnostic(m, 5, "cannot preserve canonical suite")
				return 5
			}
		}
	}
	markerID, err := os.ReadFile(marker)
	if err != nil || string(markerID) != runID || os.Remove(marker) != nil {
		diagnostic(m, 5, "staging ownership marker failed")
		return 5
	}
	m.Artifacts, err = inventory(stage, m.Canonical)
	if err != nil {
		m.Checks["sanitization"] = "invalid"
		diagnostic(m, 4, "artifact inventory failed")
		return 4
	}
	if len(m.Artifacts) != 4 && mode != "all" || len(m.Artifacts) != 12 && mode == "all" {
		diagnostic(m, 4, "unexpected artifact count")
		return 4
	}
	m.Checks["sanitization"] = "passed"
	m.Checks["integrity"] = "passed"
	m.Checks["publication"] = "passed"
	m.Finished = now()
	m.Overall = "passed"
	if result == 3 {
		m.Overall = "failed"
	}

	sums, err := writeManifest(stage, m)
	if err != nil {
		code := 5
		if errors.Is(err, errManifest) {
			code = 4
		}
		diagnostic(m, code, "cannot write public manifest")
		return code
	}
	if verify(stage, sums) != nil {
		diagnostic(m, 5, "staging integrity check failed")
		return 5
	}
	_, _, publishFingerprint, _, gitErr := fingerprint(ctx)
	if ctx.Err() == nil && (gitErr != nil || publishFingerprint != before) {
		m.Checks["git"] = "invalid"
		diagnostic(m, 4, "Git changed before publication")
		return 4
	}
	// A pre-existing empty directory is replaced only when still owned and empty.
	if ctx.Err() != nil || (empty != nil && (!owned(final, empty) || os.Remove(final) != nil)) {
		diagnostic(m, 5, "publication interrupted or destination changed")
		return 5
	}
	_, moveErr := output(ctx, "mv", "-n", "-T", "--", stage, final)
	moved := owned(final, stageInfo)
	if moved {
		stage = final
	}
	if moveErr != nil || !moved || ctx.Err() != nil || verify(final, sums) != nil {
		diagnostic(m, 5, "atomic promotion or immediate integrity check failed")
		return 5
	}
	stage = ""
	if result == 3 {
		diagnostic(m, 3, "suite failed")
	}
	fmt.Println(final)
	return result
}

func main() {
	// Remove the private build inputs before generating a publishable package.
	helper := os.Args[1]
	for _, name := range []string{"main.go", "evidence", ".owner"} {
		if os.Remove(filepath.Join(helper, name)) != nil {
			os.Exit(5)
		}
	}
	if os.Remove(helper) != nil {
		os.Exit(5)
	}
	ctx, stop := signal.NotifyContext(context.Background(), syscall.SIGHUP, syscall.SIGINT, syscall.SIGTERM)
	defer stop()
	os.Exit(execute(ctx, os.Args[2], os.Args[3]))
}
GO

if ! GO111MODULE=off GOFLAGS= go build -o "$helper/evidence" "$helper/main.go" >/dev/null 2>&1; then
    printf '%s\n' 'could not build evidence validator' >&2
    exit 2
fi
"$helper/evidence" "$helper" "$1" "${2-}" &
child=$!
wait "$child"
