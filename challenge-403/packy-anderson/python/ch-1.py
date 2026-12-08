#!/usr/bin/env python

from collections import Counter

num_bag = [
  Counter([ c for c in "zero" ]),
  Counter([ c for c in "one" ]),
  Counter([ c for c in "two" ]),
  Counter([ c for c in "three" ]),
  Counter([ c for c in "four" ]),
  Counter([ c for c in "five" ]),
  Counter([ c for c in "six" ]),
  Counter([ c for c in "seven" ]),
  Counter([ c for c in "eight" ]),
  Counter([ c for c in "nine" ])
]
def odd_letters(integer):
  bag = Counter()
  for digit in f'{integer}':
    bag += num_bag[int(digit)]
  return len([ d for d in bag.keys() if bag[d] % 2 != 0 ])

def solution(integer):
  print(f'Input: $int = {integer}')
  print(f'Output: {odd_letters(integer)}')

print('Example 1')
solution(5)

print('\nExample 2')
solution(33)

print('\nExample 3')
solution(12)

print('\nExample 4')
solution(204)

print('\nExample 5')
solution(123)
