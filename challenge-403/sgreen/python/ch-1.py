#!/usr/bin/env python3

"""Simon's solution to task 1 of The Weekly Challenge"""

from collections import Counter
import sys


def odd_letters(number: int) -> int:
    """
    Convert each digit in the given integer into its equivalent lowercase
    English word ('zero' to 'nine') and return count of letters that appear
    odd number of times.

    Params:
        number (int): A positive integer

    Returns:
        int: The number of letter that occur an odd number of times
    """
    # A list of numbers as words
    words = [
        "zero", "one", "two", "three", "four",
        "five", "six", "seven", "eight", "nine",
    ]

    # Check we have a positive integer.
    if number < 1:
        raise ValueError("You must supply a positive integer")

    # Convert the digits into one long word, and count the odd occurrences.
    number_as_word = "".join(words[int(i)] for i in str(number))
    return sum(1 for v in Counter(number_as_word).values() if v % 2)


def main():
    """Convert command line input into parameters for the function and display result"""
    result = odd_letters(int(sys.argv[1]))
    print(result)


# Call main if run from the command line
if __name__ == "__main__":
    main()
