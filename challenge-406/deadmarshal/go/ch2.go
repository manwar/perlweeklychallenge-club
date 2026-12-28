package ch2

func score(c byte) int {
	return int(c-'a') + 1
}

func equalScore(s string) bool {
	total := 0
	for i := range len(s) {
		total += score(s[i])
	}
	l := 0
	for i := range len(s) {
		l += score(s[i])
		if 2*l == total {
			return true
		}
	}
	return false
}
