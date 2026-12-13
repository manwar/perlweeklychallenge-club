#! /usr/bin/python3

def circularstringrotations(st, dir):
  roll = 0
  for v in dir:
    if v[0] == 0:
      roll += v[1]
    else:
      roll -= v[1]
  roll %= len(st)
  s1 = st + st
  return s1[roll:roll+len(st)]

import unittest

class TestCircularstringrotations(unittest.TestCase):

  def test_ex1(self):
    self.assertEqual(circularstringrotations("hello", [[1, 3], [0, 3]]), "hello", 'example 1')

  def test_ex2(self):
    self.assertEqual(circularstringrotations("abcd", [[1, 6]]), "cdab", 'example 2')

  def test_ex3(self):
    self.assertEqual(circularstringrotations("coding", [[0, 4], [1, 2]]), "dingco", 'example 3')

  def test_ex4(self):
    self.assertEqual(circularstringrotations("planet", [[0, 11], [1, 4], [0, 2]]), "netpla", 'example 4')

  def test_ex5(self):
    self.assertEqual(circularstringrotations("z", [[0, 5], [1, 9]]), "z", 'example 5')

  def test_ex6(self):
    self.assertEqual(circularstringrotations("jubilee", [[0, 12], [1, 3], [0, 9]]), "leejubi", 'example 6')

unittest.main()
