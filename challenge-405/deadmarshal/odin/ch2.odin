package ch2

import "core:testing"

substring_counter :: proc(s:string) -> int {
  sum,run:int
  for i in 0..<len(s) {
    if i > 0 && s[i] == s[i-1] do run += 1
    else do run = 1
    sum += run
  }
  return sum
}

@(test)
substring_counter_test :: proc(t:^testing.T) {
  tests := []string{"zzzz","abcd","xxyyxx","bbbabbb","m"}
  results := []int{10,4,9,13,1}
  for test,i in tests {
    got := substring_counter(test)
    testing.expectf(t,got == results[i],
		    "%q: expected %v, got %v",
		    tests,results[i],got)
  }
}

