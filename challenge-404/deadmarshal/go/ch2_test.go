package ch2

import "testing"

func TestTotalDistance(t *testing.T) {
	tests := []struct {
		name  string
		input string
		want  int
	}{
		{"Example 1", "top", 9},
		{"Example 2", "reed", 14},
		{"Example 3", "zap", 29},
		{"Example 4", "qqq", 0},
		{"Example 5", "wer", 3},
	}

	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			if got := totalDistance(tt.input); got != tt.want {
				t.Errorf("TotalDistance(%q) = %d, want %d", tt.input, got, tt.want)
			}
		})
	}
}
