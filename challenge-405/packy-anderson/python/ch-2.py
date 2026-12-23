#!/usr/bin/env python

import re
repeated = re.compile(r"(.)\1*")

def substring_counter(string):
  count = 0
  matches = repeated.finditer(string)
  for m in matches:
    n = len(m.group(0))
    count += int((n * (n+1)) / 2)
  return count

def solution(string):
  print(f'Input: $str = "{string}"')
  print(f'Output: {substring_counter(string)}')

print('Example 1')
solution("zzzz")

print('\nExample 2')
solution("abcd")

print('\nExample 3')
solution("xxyyxx")

print('\nExample 4')
solution("bbbabbb")

print('\nExample 5')
solution("m")
