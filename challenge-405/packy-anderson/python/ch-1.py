#!/usr/bin/env python

import pylcs

def single_character_delta(source, target):
  if source == target: return "false"
  l = pylcs.lcs_sequence_length(source, target)
  maxl = max(len(source), len(target))
  return "true" if l+1 == maxl else "false"

def solution(source, target):
  print(f'Input: $source = "{source}"')
  print(f'       $target = "{target}"')
  print(f'Output: {single_character_delta(source, target)}')

print('Example 1')
solution("ab", "acb")

print('\nExample 2')
solution("1203", "1213")

print('\nExample 3')
solution("a", "")

print('\nExample 4')
solution("cab", "ad")

print('\nExample 5')
solution("abc", "abc")

print('\nExample 6')
solution("abc", "cbad")

print('\nExample 7')
solution("1203", "112034")
