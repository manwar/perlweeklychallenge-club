#!/opt/homebrew/bin/python3

import sys, re

for line in sys . stdin:
    print ("true" if not re . search (r"^([^;]*);\1$", line) and \
                         re . search (r"^([^;]*)[^;]?([^;]*);\1[^;]?\2$", line)\
     else "false")
