#!/usr/bin/env python3

"""Simon's solution to task 2 of The Weekly Challenge"""

import sys


def total_distance(input_string: str) -> int:
    alphabet = "qwertyuiopasdfghjklzxcvbnm"
    if any(letter not in alphabet for letter in input_string):
        raise ValueError("Invalid characters")

    # Add a leading "q" since we start there
    input_string = "q" + input_string

    # Return the sum of all the moves we make.
    return sum(
        abs(alphabet.index(input_string[i - 1]) - alphabet.index(input_string[i]))
        for i in range(1, len(input_string))
    )


def main():
    """Convert command line input into parameters for the function and display result"""
    result = total_distance(sys.argv[1])
    print(result)


# Call main if run from the command line
if __name__ == "__main__":
    main()
