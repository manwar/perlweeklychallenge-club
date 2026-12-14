#!/opt/homebrew/bin/python3

import sys

for line in sys . stdin:
    total = 0
    dir   = 1
    for ch in line . strip ():
        total = total + int (ch) * dir
        dir   = dir * -1
    print ("true" if total == 0 else "false")
