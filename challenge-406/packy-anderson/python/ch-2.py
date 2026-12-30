#!/usr/bin/env python

base = ord("a") - 1

def equal_score(string):
  s = [ ord(c) - base for c in string ]
  for i in range(len(string) - 1):
    if sum(s[0:i+1]) == sum(s[i+1:]): return 'true'
  return 'false'

def solution(string):
  print(f'Input: $str = "{string}"')
  print(f'Output: {equal_score(string)}')

print('Example 1')
solution("bb")

print('\nExample 2')
solution("az")

print('\nExample 3')
solution("fcba")

print('\nExample 4')
solution("aaaa")

print('\nExample 5')
solution("abed")
