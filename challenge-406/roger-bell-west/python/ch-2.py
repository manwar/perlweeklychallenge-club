#! /usr/bin/python3

def equalscore(a0):
  achar = ord('a') - 1
  a = [ord(x) - achar for x in a0]
  t = sum(a)
  if t % 2 != 0:
    return False
  t2 = t // 2
  ta = 0
  for c in a:
    ta += c
    if ta == t2:
      return True
    if ta > t2:
      break
  return False

import unittest

class TestEqualscore(unittest.TestCase):

  def test_ex1(self):
    self.assertEqual(equalscore("aa"), True, 'example 1')

  def test_ex2(self):
    self.assertEqual(equalscore("az"), False, 'example 2')

  def test_ex3(self):
    self.assertEqual(equalscore("fcba"), True, 'example 3')

  def test_ex4(self):
    self.assertEqual(equalscore("aaaa"), True, 'example 4')

  def test_ex5(self):
    self.assertEqual(equalscore("abed"), False, 'example 5')

unittest.main()
