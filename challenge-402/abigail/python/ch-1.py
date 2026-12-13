#!/opt/homebrew/bin/python3

import sys
import re

for line in sys . stdin:
    print (re . sub (r"^.*[0-9].*$", "", '{:X}' . format (int (line)) \
                                                . replace ("0", "O")  \
                                                . replace ("1", "I")))
    
