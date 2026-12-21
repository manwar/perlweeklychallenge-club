package ch1

import "testing"

func TestSingleCharacterDelta(t *testing.T) {
	tests := []struct {
		name, s, t string
		want       bool
	}{
		{"Example 1", "ab", "acb", true},
		{"Example 2", "1203", "1213", true},
		{"Example 3", "a", "", true},
		{"Example 4", "cab", "ad", false},
		{"Example 5", "abc", "abc", false},
	}

	for _, tc := range tests {
		t.Run(tc.name, func(t *testing.T) {
			if got := singleCharacterDelta(tc.s, tc.t); got != tc.want {
				t.Errorf("singleCharacterDelta(%q,%q) = %v, want %v",
					tc.s, tc.t, got, tc.want)
			}
		})
	}
}
