#!/usr/bin/env python

def balanced_number(num):
  sumarr = [0,0]
  for i in range(len(num)):
    sumarr[i % 2] += int(num[i:i+1])
  return 'true' if sumarr[0] == sumarr[1] else 'false'

def solution(num):
  print(f'Input: $num = "{num}"')
  print(f'Output: {balanced_number(num)}')

print('Example 1')
solution("11")

print('\nExample 2')
solution("4202")

print('\nExample 3')
solution("25")

print('\nExample 4')
solution("937186")

print('\nExample 5')
solution("998877")
