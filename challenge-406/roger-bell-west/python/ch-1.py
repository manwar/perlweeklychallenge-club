#! /usr/bin/python3

def abbreviationmagic(a):
  if len(a) <= 2:
    return a
  else:
    b = a[0]
    b += str(len(a)-2)
    b += a[-1]
    return b

import unittest

class TestAbbreviationmagic(unittest.TestCase):

  def test_ex1(self):
    self.assertEqual(abbreviationmagic("dig"), "d1g", 'example 1')

  def test_ex2(self):
    self.assertEqual(abbreviationmagic("internationalization"), "i18n", 'example 2')

  def test_ex3(self):
    self.assertEqual(abbreviationmagic("weekly"), "w4y", 'example 3')

  def test_ex4(self):
    self.assertEqual(abbreviationmagic("perl"), "p2l", 'example 4')

  def test_ex5(self):
    self.assertEqual(abbreviationmagic("challenge"), "c7e", 'example 5')

unittest.main()
