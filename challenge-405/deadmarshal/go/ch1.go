package ch1

func singleCharacterDelta(s, t string) bool {
	m, n := len(s), len(t)
	if m < n {
		return singleCharacterDelta(t, s)
	}
	if m-n > 1 {
		return false
	}
	for i := range t {
		if s[i] != t[i] {
			if m == n {
				return s[i+1:] == t[i+1:]
			}
			return s[i+1:] == t[i:]
		}
	}
	return m == n+1
}
