package ch2

import "testing"

func TestSubstringCounter(t *testing.T) {
	tests := []struct {
		name, s string
		want    int
	}{
		{"Example 1", "zzzz", 10},
		{"Example 2", "abcd", 4},
		{"Example 3", "xxyyxx", 9},
		{"Example 4", "bbbabbb", 13},
		{"Example 5", "m", 1},
	}
	for _, tc := range tests {
		t.Run(tc.name, func(t *testing.T) {
			if got := substringCounter(tc.s); got != tc.want {
				t.Errorf("substringCounter(%q) = %d, want %d",
					tc.s, got, tc.want)
			}
		})
	}
}
