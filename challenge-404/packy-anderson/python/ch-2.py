#!/usr/bin/env python

index = dict(
  zip(list('qwertyuiopasdfghjklzxcvbnm'), range(26))
)

def total_distance(string):
  dist, last = 0, 0
  for c in string:
    dist += abs(last - index[c])
    last = index[c]
  return dist

def solution(string):
  print(f'Input: $str = "{string}"')
  print(f'Output: {total_distance(string)}')

print('Example 1')
solution("top")

print('\nExample 2')
solution("reed")

print('\nExample 3')
solution("zap")

print('\nExample 4')
solution("qqq")

print('\nExample 5')
solution("wer")
