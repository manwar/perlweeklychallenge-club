#!/usr/bin/env python3

"""Simon's solution to task 1 of The Weekly Challenge"""

from fractions import Fraction
import re
import sys


def fractional_addition_subtraction(expr) -> str:
    """
    Returns the calculation result of given expression in string format. If
    final result is an integer, change it to the format of fraction that has
    a denominator 1.

    Params:
        expr (str): The supplied string.

    Returns:
        str: The resulting sum.

    """
    # Extract the fractions from the string
    fractions = re.findall(r"([+-]?\d+/-?\d+)", expr)

    # Calculate the sum and return the result
    total = sum(Fraction(f) for f in fractions)
    return str(total) + ("/1" if total.denominator == 1 else "")


def main():
    """Convert command line input into parameters for the function and display result"""
    result = fractional_addition_subtraction(sys.argv[1])
    print(result)


# Call main if run from the command line
if __name__ == "__main__":
    main()
