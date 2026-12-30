#!/usr/bin/env python

def abbreviation_magic(string):
  length = len(string) - 2
  if length <= 0: return string
  return string.replace(string[1:length+1], str(length))

def solution(string):
  print(f'Input: $str = "{string}"')
  print(f'Output: "{abbreviation_magic(string)}"')

print('Example 1')
solution("dig")

print('\nExample 2')
solution("internationalization")

print('\nExample 3')
solution("weekly")

print('\nExample 4')
solution("perl")

print('\nExample 5')
solution("challenge")

print('\nToo Short')
solution("it")
