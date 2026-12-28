#!/usr/bin/env python3

"""Simon's solution to task 2 of The Weekly Challenge"""

import re
import sys


def equal_score(input_string: str) -> bool:
    """
    Find out if there exists an index i such that the given string can be
    split into two non-empty substrings str[0..i] and str[(i + 1)..(n - 1)]
    that have equal scores. The score of a string is the sum of the positions
    of its characters in the alphabets: a=1, b=2 etc.

    Params:
        input_string (str): The supplied string

    Returns:
        bool: Whether the criteria is met
    """
    # Check we only have lower case letters
    if not re.search(r"^[a-z]+$", input_string):
        raise ValueError("String must contain lower case letters only")

    # Convert the string into a list of integers (a=1, z=26)
    numbers = [ord(letter) - ord("a") + 1 for letter in input_string]

    # Check whether we can meet the criteria
    return any(
        sum(numbers[:idx]) == sum(numbers[idx:]) for idx in range(1, len(numbers))
    )


def main():
    """Convert command line input into parameters for the function and display result"""
    result = equal_score(sys.argv[1])
    print("true" if result else "false")


# Call main if run from the command line
if __name__ == "__main__":
    main()
