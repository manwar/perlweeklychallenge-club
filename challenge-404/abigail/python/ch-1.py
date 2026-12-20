#!/opt/homebrew/bin/python3

import sys, re

for line in sys . stdin:
    print (re . sub (r'[aeiou]', "", line . strip ()))
