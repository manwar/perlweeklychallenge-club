#!/usr/bin/env python3

"""Simon's solution to task 2 of The Weekly Challenge"""

import re
import sys


def balanced_number(input_string: str) -> bool:
    """
    Find out if the given number is balanced. A string of digits is balanced
    if the sum of the digits at even indices is equal to the sum of digits
    at odd indices.

    Params:
        input_string: A positive integer, as a string

    Returns:
        bool: Whether the criteria is met
    """
    # Check the input string only contains digits
    if not re.search(r"^\d+$", input_string):
        raise ValueError("The string can only contain digits")

    # Use splicing to see if the odd and even digit sums are equal
    str_length = len(input_string)
    return sum(int(i) for i in input_string[0:str_length:2]) == sum(
        int(i) for i in input_string[1:str_length:2]
    )


def main():
    """Convert command line input into parameters for the function and display result"""
    result = balanced_number(sys.argv[1])
    print("true" if result else "false")


# Call main if run from the command line
if __name__ == "__main__":
    main()
