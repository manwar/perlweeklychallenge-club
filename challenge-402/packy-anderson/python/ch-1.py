#!/usr/bin/env python

def letters_only_hex(expr):
  out = ('%X' % int(expr)).translate(str.maketrans("01", "OI"))
  for letter in out:
    if letter not in "ABCDEFIO":
      return ""
  return out

def solution(expr):
  print(f'Input: $expr = "{expr}"')
  print(f'Output: "{letters_only_hex(expr)}"')

print('Example 1')
solution("16")

print('\nExample 2')
solution("10")

print('\nExample 3')
solution("2748")

print('\nExample 4')
solution("4098")

print('\nExample 5')
solution("68719476735")
