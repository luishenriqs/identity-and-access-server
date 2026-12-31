//go:build integration

package testutil

import (
	"context"
	"errors"
	"fmt"
	"github.com/jackc/pgx/v5/pgconn"
	"net"
	"os"
	"os/exec"
	"strings"
	"syscall"
	"testing"
	"time"
)

func TestPostgresSmoke(t *testing.T) {
	for range 2 {
		var id string
		if !t.Run("isolated", func(t *testing.T) {
			pool, containerID, err := startPostgres(t.Context(), t)
			id = containerID
			if err != nil {
				t.Fatal(err)
			}
			var one int
			if err := pool.QueryRow(t.Context(), "SELECT 1").Scan(&one); err != nil || one != 1 {
				t.Fatal("SELECT 1 did not return 1")
			}
		}) {
			t.Fail()
		}
		if id != "" {
			assertContainerRemoved(t, id)
		}
	}
}

func TestPostgresTeardown(t *testing.T) {
	const marker = "IAS_TEST_POSTGRES_TEARDOWN_CHILD"
	if os.Getenv(marker) == "1" {
		t.Run("intentional_failure", func(t *testing.T) {
			_, id, err := startPostgres(t.Context(), t)
			if err != nil {
				t.Fatal(err)
			}
			fmt.Println("IAS_CONTAINER_ID=" + id)
			t.Fatal("IAS_INTENTIONAL_FAILURE")
		})
		return
	}

	ctx, cancel := context.WithTimeout(t.Context(), 3*time.Minute)
	defer cancel()
	cmd := exec.CommandContext(ctx, os.Args[0], "-test.run=^TestPostgresTeardown$", "-test.v")
	cmd.Env = append(os.Environ(), marker+"=1")
	out, err := cmd.CombinedOutput()
	var exit *exec.ExitError
	if !errors.As(err, &exit) || exit.ExitCode() != 1 {
		t.Fatalf("expected controlled test failure, got %v", err)
	}

	var id string
	found := false
	for line := range strings.Lines(string(out)) {
		if value, ok := strings.CutPrefix(line, "IAS_CONTAINER_ID="); ok {
			id = strings.TrimSpace(value)
		}
		found = found || strings.Contains(line, "IAS_INTENTIONAL_FAILURE")
	}
	if id == "" || !found {
		t.Fatal("child did not reach the intentional failure with a running container")
	}
	assertContainerRemoved(t, id)
	if strings.Contains(string(out), "failed to remove PostgreSQL container") {
		t.Fatal("the child reported a cleanup failure")
	}
}

func TestPostgresCanceled(t *testing.T) {
	for _, tt := range []struct {
		name    string
		context func(context.Context) (context.Context, context.CancelFunc)
		want    error
	}{
		{"canceled", func(parent context.Context) (context.Context, context.CancelFunc) {
			ctx, cancel := context.WithCancel(parent)
			cancel()
			return ctx, cancel
		}, context.Canceled},
		{"expired", func(parent context.Context) (context.Context, context.CancelFunc) {
			return context.WithDeadline(parent, time.Unix(0, 0))
		}, context.DeadlineExceeded},
	} {
		t.Run(tt.name, func(t *testing.T) {
			ctx, cancel := tt.context(t.Context())
			defer cancel()
			pool, id, err := startPostgres(ctx, t)
			if pool != nil || id != "" || !errors.Is(err, tt.want) {
				t.Fatalf("expected %v without provisioning, got %v", tt.want, err)
			}
		})
	}
}

func assertContainerRemoved(t *testing.T, id string) {
	t.Helper()
	ctx, cancel := context.WithTimeout(t.Context(), 15*time.Second)
	defer cancel()
	out, err := exec.CommandContext(ctx, "docker", "ps", "-aq", "--filter", "id="+id).Output()
	if err != nil {
		t.Fatalf("could not verify removal of container %s", id)
	}
	if strings.TrimSpace(string(out)) != "" {
		t.Fatalf("container %s remains after cleanup", id)
	}
}

type unauthorizedDiagnostic struct{ error }

func (unauthorizedDiagnostic) Unauthorized() {}

func TestPostgresError(t *testing.T) {
	const sensitive = "postgresql://name:secret@host/db token=synthetic-token password=other-secret"
	raw := errors.New(sensitive)
	for _, tt := range []struct {
		name     string
		cause    error
		detail   string
		sentinel error
	}{
		{"canceled", errors.Join(raw, context.Canceled), "context canceled", context.Canceled},
		{"deadline", errors.Join(raw, context.DeadlineExceeded), "context deadline exceeded", context.DeadlineExceeded},
		{"refused", errors.Join(raw, syscall.ECONNREFUSED), "connection refused", nil},
		{"network timeout", &net.DNSError{Err: sensitive, Name: sensitive, IsTimeout: true}, "DNS lookup failed", nil},
		{"authentication", &pgconn.PgError{Code: "28P01", Message: sensitive}, "PostgreSQL authentication rejected", nil},
		{"arbitrary SQLSTATE", &pgconn.PgError{Code: sensitive, Message: sensitive}, "PostgreSQL rejected the request", nil},
		{"registry access", unauthorizedDiagnostic{raw}, "infrastructure access denied", nil},
		{"unknown", raw, "operational failure", nil},
	} {
		t.Run(tt.name, func(t *testing.T) {
			err := postgresError("provision", tt.cause)
			if err.Error() != "provision: "+tt.detail || errors.Is(err, raw) {
				t.Fatal("expected only the safe diagnostic and no original error")
			}
			for _, sentinel := range []error{context.Canceled, context.DeadlineExceeded} {
				if errors.Is(err, sentinel) != (sentinel == tt.sentinel) {
					t.Fatalf("unexpected classification for %v", sentinel)
				}
			}
		})
	}
}
