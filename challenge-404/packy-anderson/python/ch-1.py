#!/usr/bin/env python

import re

def vowel_extractor(string):
  return re.sub(r'[aeiou]', '', string)

def solution(string):
  print(f'Input: $str = "{string}"')
  print(f'Output: "{vowel_extractor(string)}"')

print('Example 1')
solution("algorithm")

print('\nExample 2')
solution("uoiea")

print('\nExample 3')
solution("rhythms")

print('\nExample 4')
solution("baaabaa")

print('\nExample 5')
solution("z")
