package ch1

import "testing"

func TestAbbreviationMagic(t *testing.T) {
	tests := []struct {
		name, input, want string
	}{
		{"example 1", "dig", "d1g"},
		{"example 2", "internationalization", "i18n"},
		{"example 3", "weekly", "w4y"},
		{"example 4", "perl", "p2l"},
		{"example 5", "challenge", "c7e"},
	}
	for _, tc := range tests {
		t.Run(tc.name, func(t *testing.T) {
			if got := abbreviationMagic(tc.input); got != tc.want {
				t.Errorf("abbreviationMagic(%q) = %v, want %v",
					tc.input, got, tc.want)
			}
		})
	}
}
