//go:build integration

package testutil

import (
	"context"
	"errors"
	"fmt"
	"io"
	"log"
	"net"
	"syscall"
	"testing"
	"time"

	"github.com/jackc/pgx/v5/pgconn"
	"github.com/jackc/pgx/v5/pgxpool"
	"github.com/testcontainers/testcontainers-go"
	"github.com/testcontainers/testcontainers-go/modules/postgres"
)

// Postgres starts an isolated PostgreSQL instance and returns a checked pool.
// The test owns the pool and container through its registered cleanup.
func Postgres(ctx context.Context, t *testing.T) (*pgxpool.Pool, error) {
	t.Helper()
	pool, _, err := startPostgres(ctx, t)
	return pool, err
}

func startPostgres(ctx context.Context, t *testing.T) (*pgxpool.Pool, string, error) {
	t.Helper()
	ctx, cancel := context.WithTimeout(ctx, 2*time.Minute)
	defer cancel()
	if err := ctx.Err(); err != nil {
		return nil, "", err
	}

	container, err := postgres.Run(ctx, "postgres:16-alpine",
		testcontainers.WithLogger(log.New(io.Discard, "", 0)),
		postgres.WithDatabase("ias_test"),
		postgres.WithUsername("ias_test"),
		postgres.WithPassword("synthetic-test-password"),
		postgres.BasicWaitStrategies(),
	)
	var id string
	if container != nil {
		id = container.GetContainerID()
		t.Cleanup(func() {
			cleanup, cancel := context.WithTimeout(context.Background(), 30*time.Second)
			defer cancel()
			if err := container.Terminate(cleanup); err != nil {
				t.Errorf("%s", postgresError("failed to remove PostgreSQL container "+id, err))
			}
		})
	}
	if err != nil {
		return nil, id, postgresError("start PostgreSQL container", err)
	}

	dsn, err := container.ConnectionString(ctx, "sslmode=disable")
	if err != nil {
		return nil, id, postgresError("resolve PostgreSQL address", err)
	}
	pool, err := pgxpool.New(ctx, dsn)
	if err != nil {
		return nil, id, postgresError("configure PostgreSQL pool", err)
	}
	t.Cleanup(pool.Close)
	if err := pool.Ping(ctx); err != nil {
		return nil, id, postgresError("ping PostgreSQL", err)
	}
	return pool, id, nil
}

// Report only fixed diagnostic categories. Upstream error messages and fields
// can contain connection strings, credentials, or registry responses.
func postgresError(stage string, cause error) error {
	var pgError *pgconn.PgError
	var configError *pgconn.ParseConfigError
	var dnsError *net.DNSError
	var connectError *pgconn.ConnectError
	var networkError net.Error
	var unauthorized interface {
		error
		Unauthorized()
	}
	var forbidden interface {
		error
		Forbidden()
	}
	var unavailable interface {
		error
		Unavailable()
	}
	var notFound interface {
		error
		NotFound()
	}

	var detail string
	switch {
	case errors.Is(cause, context.Canceled):
		return fmt.Errorf("%s: %w", stage, context.Canceled)
	case errors.Is(cause, context.DeadlineExceeded):
		return fmt.Errorf("%s: %w", stage, context.DeadlineExceeded)
	case errors.As(cause, &pgError):
		switch pgError.Code {
		case "28P01", "28000":
			detail = "PostgreSQL authentication rejected"
		case "3D000":
			detail = "PostgreSQL database unavailable"
		default:
			detail = "PostgreSQL rejected the request"
		}
	case errors.As(cause, &unauthorized), errors.As(cause, &forbidden):
		detail = "infrastructure access denied"
	case errors.As(cause, &unavailable):
		detail = "infrastructure service unavailable"
	case errors.As(cause, &notFound):
		detail = "infrastructure resource not found"
	case errors.Is(cause, syscall.ECONNREFUSED):
		detail = "connection refused"
	case errors.As(cause, &configError):
		detail = "invalid PostgreSQL connection configuration"
	case errors.As(cause, &dnsError):
		detail = "DNS lookup failed"
	case errors.As(cause, &networkError) && networkError.Timeout():
		detail = "network operation timed out"
	case errors.As(cause, &connectError):
		detail = "PostgreSQL connection failed"
	default:
		detail = "operational failure"
	}
	return fmt.Errorf("%s: %s", stage, detail)
}
