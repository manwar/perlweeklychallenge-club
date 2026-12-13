package ch1

var digitNames = [10]string{
	"zero", "one", "two", "three", "four",
	"five", "six", "seven", "eight", "nine",
}

func countLetters(s string) int {
	h := map[rune]int{}
	for _, c := range s {
		h[c]++
	}
	n := 0
	for _, v := range h {
		if v&1 == 1 {
			n++
		}
	}
	return n
}

func oddLetters(n int) int {
	if n == 0 {
		return countLetters(digitNames[0])
	}
	var digits []int
	for n > 0 {
		digits = append(digits, n%10)
		n /= 10
	}
	var s string
	for i := len(digits) - 1; i >= 0; i-- {
		s += digitNames[digits[i]]
	}
	return countLetters(s)
}
