package ch2

func substringCounter(s string) int {
	sum, run := 0, 0
	for i := range len(s) {
		if i > 0 && s[i] == s[i-1] {
			run++
		} else {
			run = 1
		}
		sum += run
	}
	return sum
}
