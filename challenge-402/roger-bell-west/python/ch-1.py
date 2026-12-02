#! /usr/bin/python3

def lettersonlyhex(a0):
  a = 0
  for c in a0:
    a *= 10
    a += int(c)
  v = []
  while True:
    d = a % 16
    if d >= 10:
      v.append(chr(55 + d))
    elif d == 0:
      v.append("O")
    elif d == 1:
      v.append("I")
    else:
      return ""
    a //= 16
    if a == 0:
      break
  v.reverse()
  return "".join(v)

import unittest

class TestLettersonlyhex(unittest.TestCase):

  def test_ex1(self):
    self.assertEqual(lettersonlyhex("16"), "IO", 'example 1')

  def test_ex2(self):
    self.assertEqual(lettersonlyhex("10"), "A", 'example 2')

  def test_ex3(self):
    self.assertEqual(lettersonlyhex("2748"), "ABC", 'example 3')

  def test_ex4(self):
    self.assertEqual(lettersonlyhex("4098"), "", 'example 4')

  def test_ex5(self):
    self.assertEqual(lettersonlyhex("68719476735"), "FFFFFFFFF", 'example 5')

unittest.main()
