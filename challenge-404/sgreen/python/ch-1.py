#!/usr/bin/env python3

"""Simon's solution to task 1 of The Weekly Challenge"""

import re
import sys


def vowel_extractor(input_string: str) -> str:
    return re.sub("[aeiou]", "", input_string, flags=re.IGNORECASE)


def main():
    """Convert command line input into parameters for the function and display result"""
    result = vowel_extractor(sys.argv[1])
    print('"' + result + '"')


# Call main if run from the command line
if __name__ == "__main__":
    main()
