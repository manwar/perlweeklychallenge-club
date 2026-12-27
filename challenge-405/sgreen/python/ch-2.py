#!/usr/bin/env python3

"""Simon's solution to task 2 of The Weekly Challenge"""

import re
import sys


def substr_counter(input_string: str) -> int:
    """
    Find the total count of contiguous non-empty substrings whose characters
    are all identical. Each positional occurrence of a uniform substring is
    counted separately by summing over every consecutive run of matching
    characters.

    Params:
        input_string (str): The supplied string

    Returns:
        int: The total count
    """
    count = 0
    # Find all groups of contiguous characters
    for block in re.findall(r"((.)\2*)", input_string):
        # Add the triangular number of the length to the count
        length = len(block[0])
        count += length * (length + 1) // 2

    return count


def main():
    """Convert command line input into parameters for the function and display result"""
    result = substr_counter(sys.argv[1])
    print(result)


# Call main if run from the command line
if __name__ == "__main__":
    main()
