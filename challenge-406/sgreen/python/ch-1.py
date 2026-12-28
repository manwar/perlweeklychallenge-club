#!/usr/bin/env python3

"""Simon's solution to task 1 of The Weekly Challenge"""

import sys


def abbreviation_magic(input_string: str) -> str:
    """
    Create abbreviation of the given string using the expression: first_char +
    str(length - 2) + last_char when the string size is > 2 otherwise keep it
    as is.

    Params:
        input_string (str): The supplied string

    Returns:
        str: The resulting string
    """
    return (
        input_string[0] + str(len(input_string) - 2) + input_string[-1]
        if len(input_string) > 2
        else input_string
    )


def main():
    """Convert command line input into parameters for the function and display result"""
    result = abbreviation_magic(sys.argv[1])
    print(result)


# Call main if run from the command line
if __name__ == "__main__":
    main()
