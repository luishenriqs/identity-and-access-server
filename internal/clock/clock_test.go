package clock

import (
	"sync"
	"testing"
	"time"
)

func TestFakeClock(t *testing.T) {
	initial := time.Date(2026, 11, 18, 9, 0, 0, 0, time.FixedZone("test", -3*60*60))
	for _, tt := range []struct {
		name  string
		delta time.Duration
	}{
		{"forward", time.Minute},
		{"backward", -time.Minute},
		{"zero", 0},
	} {
		t.Run(tt.name, func(t *testing.T) {
			t.Parallel()
			c := NewFakeClock(initial)
			c.Advance(tt.delta)
			if got := c.Now(); got != initial.Add(tt.delta).UTC() {
				t.Fatalf("after Advance: got %v", got)
			}
			c.Set(initial)
			if got := c.Now(); got != initial.UTC() {
				t.Fatalf("after Set: got %v", got)
			}
		})
	}
}

func TestFakeClockConcurrent(t *testing.T) {
	start := time.Unix(0, 0).UTC()
	c := NewFakeClock(start)
	var workers sync.WaitGroup
	for range 32 {
		workers.Go(func() {
			c.Advance(time.Second)
			_ = c.Now()
		})
	}
	workers.Wait()
	if want := start.Add(32 * time.Second); c.Now() != want {
		t.Fatalf("got %v, want %v", c.Now(), want)
	}
}

func TestRealClockUTC(t *testing.T) {
	if got := (RealClock{}).Now(); got.Location() != time.UTC {
		t.Fatalf("got location %v", got.Location())
	}
}
