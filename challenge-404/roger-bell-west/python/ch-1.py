#! /usr/bin/python3

def vowelextractor(a):
  return "".join([i for i in a if i != "a" and i != "e" and i != "i" and i != "o" and i != "u"])

import unittest

class TestVowelextractor(unittest.TestCase):

  def test_ex1(self):
    self.assertEqual(vowelextractor("algorithm"), "lgrthm", 'example 1')

  def test_ex2(self):
    self.assertEqual(vowelextractor("uoiea"), "", 'example 2')

  def test_ex3(self):
    self.assertEqual(vowelextractor("rhythms"), "rhythms", 'example 3')

  def test_ex4(self):
    self.assertEqual(vowelextractor("baaabaa"), "bb", 'example 4')

  def test_ex5(self):
    self.assertEqual(vowelextractor("z"), "z", 'example 5')

unittest.main()
