package ch2

import "strings"

const keyboard = "qwertyuiopasdfghjklzxcvbnm"

func totalDistance(s string) int {
	prev, sum := 0, 0
	for _, r := range s {
		idx := strings.IndexRune(keyboard, r)
		sum += abs(prev - idx)
		prev = idx
	}
	return sum
}

func abs(n int) int {
	if n < 0 {
		return -n
	}
	return n
}
