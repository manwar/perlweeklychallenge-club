#! /usr/bin/python3

def levenshtein_distance(s1,s2):
    if len(s1) > len(s2):
        s1,s2 = s2,s1
    distances = range(len(s1) + 1)
    for index2,char2 in enumerate(s2):
        newDistances = [index2+1]
        for index1,char1 in enumerate(s1):
            if char1 == char2:
                newDistances.append(distances[index1])
            else:
                newDistances.append(1 + min((distances[index1],
                                             distances[index1+1],
                                             newDistances[-1])))
        distances = newDistances
    return distances[-1]
  
def singlecharacterdelta(a, b):
  return levenshtein_distance(a, b) == 1

import unittest

class TestSinglecharacterdelta(unittest.TestCase):

  def test_ex1(self):
    self.assertEqual(singlecharacterdelta("ab", "acb"), True, 'example 1')

  def test_ex2(self):
    self.assertEqual(singlecharacterdelta("1203", "1213"), True, 'example 2')

  def test_ex3(self):
    self.assertEqual(singlecharacterdelta("a", ""), True, 'example 3')

  def test_ex4(self):
    self.assertEqual(singlecharacterdelta("cab", "ad"), False, 'example 4')

  def test_ex5(self):
    self.assertEqual(singlecharacterdelta("abc", "abc"), False, 'example 5')

unittest.main()
