#! /usr/bin/python3

from collections import Counter

def oddletters(a0):
  digits = [
        "zero",
        "one",
        "two",
        "three",
        "four",
        "five",
        "six",
        "seven",
        "eight",
        "nine"
    ]
  c = Counter()
  a = a0
  while True:
    d = a % 10
    c += Counter(list(digits[d]))
    a //= 10
    if a == 0:
      break
  return len([i for i in c.values() if i % 2 != 0])

import unittest

class TestOddletters(unittest.TestCase):

  def test_ex1(self):
    self.assertEqual(oddletters(5), 4, 'example 1')

  def test_ex2(self):
    self.assertEqual(oddletters(33), 0, 'example 2')

  def test_ex3(self):
    self.assertEqual(oddletters(12), 4, 'example 3')

  def test_ex4(self):
    self.assertEqual(oddletters(204), 7, 'example 4')

  def test_ex5(self):
    self.assertEqual(oddletters(123), 5, 'example 5')

unittest.main()
