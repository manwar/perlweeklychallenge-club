package ch1

import "testing"

func TestOddLetters(t *testing.T) {
	tests := []struct {
		name  string
		input int
		want  int
	}{
		{"Example 1", 5, 4},
		{"Example 2", 33, 0},
		{"Example 3", 12, 4},
		{"Example 4", 204, 7},
		{"Example 5", 123, 5},
	}

	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			if got := oddLetters(tt.input); got != tt.want {
				t.Errorf("oddLetters(%d) = %d, want %d", tt.input, got, tt.want)
			}
		})
	}
}
