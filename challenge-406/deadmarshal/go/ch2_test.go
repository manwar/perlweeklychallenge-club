package ch2

import "testing"

func TestEqualScore(t *testing.T) {
	tests := []struct {
		name  string
		input string
		want  bool
	}{
		{"example 1", "aa", true},
		{"example 2", "az", false},
		{"example 3", "fcba", true},
		{"example 4", "aaaa", true},
		{"example 5", "abed", false},
	}
	for _, tc := range tests {
		t.Run(tc.name, func(t *testing.T) {
			if got := equalScore(tc.input); got != tc.want {
				t.Errorf("equalScore(%q) = %v, want %v",
					tc.input, got, tc.want)
			}
		})
	}
}
