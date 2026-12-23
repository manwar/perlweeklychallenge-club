#! /usr/bin/python3

def substringcounter(a):
  t = 0
  i = 0
  while True:
    if i >= len(a):
      break
    for j in range(len(a), i, -1):
      if all(x == a[i] for x in a[i:j]):
        tx = j - i
        t += tx * (tx + 1) // 2
        i = j
        break
  return t

import unittest

class TestSubstringcounter(unittest.TestCase):

  def test_ex1(self):
    self.assertEqual(substringcounter("zzzz"), 10, 'example 1')

  def test_ex2(self):
    self.assertEqual(substringcounter("abcd"), 4, 'example 2')

  def test_ex3(self):
    self.assertEqual(substringcounter("xxyyxx"), 9, 'example 3')

  def test_ex4(self):
    self.assertEqual(substringcounter("bbbabbb"), 13, 'example 4')

  def test_ex5(self):
    self.assertEqual(substringcounter("m"), 1, 'example 5')

unittest.main()
