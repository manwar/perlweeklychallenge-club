package ch2

import (
	"strconv"
)

func balancedNumber(n int) bool {
	t := 0
	for _, c := range strconv.Itoa(n) {
		t = int(c-'0') - t
	}
	return t == 0
}
