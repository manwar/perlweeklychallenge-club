#! /usr/bin/python3

from itertools import islice
import collections

# https://docs.python.org/3/library/itertools.html
def sliding_window(iterable, n):
    # sliding_window('ABCDEFG', 4) --> ABCD BCDE CDEF DEFG
    it = iter(iterable)
    window = collections.deque(islice(it, n), maxlen=n)
    if len(window) == n:
        yield tuple(window)
    for x in it:
        window.append(x)
        yield tuple(window)

def totaldistance(a):
  kbd = dict()
  for i, c in enumerate([
      'q', 'w', 'e', 'r', 't', 'y', 'u', 'i', 'o', 'p',
      'a', 's', 'd', 'f', 'g', 'h', 'j', 'k', 'l',
      'z', 'x', 'c', 'v', 'b', 'n', 'm'
  ]):
    kbd[c] = i
  tot = 0
  cl = list(a)
  cl.insert(0, "q")
  for c in sliding_window(cl, 2):
    tot += abs(kbd[c[0]] - kbd[c[1]])
  return tot

import unittest

class TestTotaldistance(unittest.TestCase):

  def test_ex1(self):
    self.assertEqual(totaldistance("top"), 9, 'example 1')

  def test_ex2(self):
    self.assertEqual(totaldistance("reed"), 14, 'example 2')

  def test_ex3(self):
    self.assertEqual(totaldistance("zap"), 29, 'example 3')

  def test_ex4(self):
    self.assertEqual(totaldistance("qqq"), 0, 'example 4')

  def test_ex5(self):
    self.assertEqual(totaldistance("wer"), 3, 'example 5')

unittest.main()
