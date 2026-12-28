package ch1

import "strconv"

func abbreviationMagic(s string) string {
	n := len(s)
	if n < 2 {
		return s
	}
	return string(s[0]) + strconv.Itoa(n-2) + string(s[n-1])
}
