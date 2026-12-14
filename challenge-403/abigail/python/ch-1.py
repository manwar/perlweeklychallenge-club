#!/opt/homebrew/bin/python3

import sys
import re

words = ["zero", "one", "two", "thr",   "four",
         "five", "six", "svn", "eight", "ie"]

def get_word (match):
    return words [int (match . group (0))]

for line in sys . stdin:
    letters = {}
    for ch in re . sub (r'[0-9]', get_word, line . strip ()):
        letters [ch] = letters [ch] + 1 if ch in letters else 1

    odds = 0
    for _, count in letters . items ():
        odds = odds + count % 2

    print (odds)
