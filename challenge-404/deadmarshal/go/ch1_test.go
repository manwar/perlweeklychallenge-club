package ch1

import "testing"

func TestVowelExtractor(t *testing.T) {
	tests := []struct {
		name  string
		input string
		want  string
	}{
		{"Example 1", "algorithm", "lgrthm"},
		{"Example 2", "uoiea", ""},
		{"Example 3", "rhythms", "rhythms"},
		{"Example 4", "baaabaa", "bb"},
		{"Example 5", "z", "z"},
	}

	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			if got := vowelExtractor(tt.input); got != tt.want {
				t.Errorf("VowelExtractor(%q) = %q, want %q", tt.input, got, tt.want)
			}
		})
	}
}
