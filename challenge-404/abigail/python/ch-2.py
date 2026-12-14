#!/opt/homebrew/bin/python3

import sys

i = 0
index = {}
for ch in "qwertyuiopasdfghjklzxcvbnm":
    index [ch] = i
    i = i + 1

for line in sys . stdin:
    distance = 0
    pindex   = 0
    for ch in line . strip ():
        distance = distance + abs (pindex - index [ch])
        pindex   = index [ch]
    print (distance)

