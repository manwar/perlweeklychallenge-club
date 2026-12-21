#!/usr/bin/env python3

def single_character_delta(s:str,t:str) -> bool:
  m,n = len(s),len(t)
  if m < n: return single_character_delta(t,s)
  if m - n > 1: return False
  for i,(a,b) in enumerate(zip(s,t)):
    if a != b:
      if m == n:
        return s[i+1:] == t[i+1:]
      return s[i+1:] == t[i:]
  return m == n+1

tests = [
    ("ab", "acb", True),
    ("1203", "1213", True),
    ("a", "", True),
    ("cab", "ad", False),
    ("abc", "abc", False),
]

for s,t,ex in tests:
  assert single_character_delta(s,t) == ex,\
    f"failed for {s!r} and {t!r}"

print("all tests passed")

