#!/usr/bin/env python3
from itertools import groupby

def substring_counter(s: str) -> int:
  total = 0
  for _, group in groupby(s):
    n = sum(1 for _ in group)
    total += n * (n+1) // 2
  return total

tests = [
  ("zzzz", 10),
  ("abcd", 4),
  ("xxyyxx", 9),
  ("bbbabbb", 13),
  ("m", 1),
]

for i, (s,ex) in enumerate(tests, start=1):
  got = substring_counter(s)
  assert got == ex,\
    (f"Example {i}: substring_counter({s!r}) = {got},want {ex}")
  
print("all tests passed")
  
