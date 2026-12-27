#!/opt/homebrew/bin/python3

import sys

for line in sys . stdin:
    total = 0
    cur_l = 0
    prev  = " "
    for ch in line . strip ():
        cur_l = cur_l + 1 if ch == prev else 1
        total = total + cur_l
        prev  = ch
    print (total)
