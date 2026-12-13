package ch2

import "testing"

func TestBalancedNumber(t *testing.T) {
	tests := []struct {
		name  string
		input int
		want  bool
	}{
		{"Example 1", 11, true},
		{"Example 2", 4202, true},
		{"Example 3", 25, false},
		{"Example 4", 937186, false},
		{"Example 5", 998877, true},
	}

	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			if got := balancedNumber(tt.input); got != tt.want {
				t.Errorf("balancedNumber(%d) = %v, want %v", tt.input, got, tt.want)
			}
		})
	}
}
