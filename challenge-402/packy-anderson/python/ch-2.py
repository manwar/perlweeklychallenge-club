#!/usr/bin/env python

def circular_string_rotations(string, directions):
  shifts = []
  count = 1
  while directions:
    d, times = directions.pop(0)
    shifts.append(f'\nOperation {count}: [{d},{times}]')
    count += 1
    if d == 0: # rotate left
      for i in range(1, times+1):
        string = string[1:] + string[0:1]
        shifts.append(f'Left {i}: {string}')
    else: # rotate right
      for i in range(1, times+1):
        string = string[-1:] + string[0:-1]
        shifts.append(f'Right {i}: {string}')
  return string, shifts

def solution(string, directions):
  print(f'Input: $str = "{string}"')
  dir = [ f'[{e[0]}, {e[1]}]' for e in directions ]
  print(f'       @directions = ({", ".join(dir)})')
  out, shifts = circular_string_rotations(string, directions)
  print(f'Output: "{out}"\n{"\n".join(shifts)}')

print('Example 1')
solution("hello", [[1, 3], [0, 3]])

print('\nExample 2')
solution("abcd", [[1, 6], ])

print('\nExample 3')
solution("coding", [[0, 4], [1, 2]])

print('\nExample 4')
solution("planet", [[0, 11], [1, 4], [0, 2]])

print('\nExample 5')
solution("z", [[0, 5], [1, 9]])

print('\nExample 6')
solution("jubilee", [[0, 12], [1, 3], [0, 9]])
