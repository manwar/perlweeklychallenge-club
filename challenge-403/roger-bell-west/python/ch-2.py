#! /usr/bin/python3

def balancednumber(a):
  tot = 0
  for d in a:
    tot = -tot + int(d)
  return tot == 0

import unittest

class TestBalancednumber(unittest.TestCase):

  def test_ex1(self):
    self.assertEqual(balancednumber("11"), True, 'example 1')

  def test_ex2(self):
    self.assertEqual(balancednumber("4202"), True, 'example 2')

  def test_ex3(self):
    self.assertEqual(balancednumber("25"), False, 'example 3')

  def test_ex4(self):
    self.assertEqual(balancednumber("937186"), False, 'example 4')

  def test_ex5(self):
    self.assertEqual(balancednumber("998877"), True, 'example 5')

unittest.main()
