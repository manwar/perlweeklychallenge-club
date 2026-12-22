package ch1

import "core:testing"

single_character_delta :: proc(s,t:string) -> bool {
  m,n := len(s),len(t)
  if m < n do return single_character_delta(t,s)
  if m - n > 1 do return false
  for i in 0..<n {
    if s[i] != t[i] {
      if m == n do return s[i+1:] == t[i+1:]
      return s[i+1:] == t[i:]
    }
  }
  return m == n+1
}

@(test)
single_character_delta_test :: proc(t: ^testing.T) {
  tests := [][2]string{
    {"ab", "acb"},
    {"1203", "1213"},
    {"a", ""},
    {"cab", "ad"},
    {"abc", "abc"},
  }
  results := []bool{true, true, true, false, false}
  for test,i in tests {
    got := single_character_delta(test[0],test[1])
    testing.expectf(t,got == results[i],
		    "(%q,%q): expected %v, got %v",
		    test[0],test[1],results[i],got)
  }  
}

