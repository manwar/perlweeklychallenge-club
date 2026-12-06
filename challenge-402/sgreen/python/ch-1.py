#!/usr/bin/env python3

"""Simon's solution to task 1 of The Weekly Challenge"""

import sys
import re


def letter_only_hex(n: int) -> str:
    """
    Convert the given string into its uppercase hexadecimal representation.
    Replace every digit '0' with the letter 'O', also replace every digit '1'
    with the letter 'I'. The resulting string should only contain characters:
    'A', 'B', 'C', 'D', 'E', 'F', 'I', and 'O'.

    Params:
        n (int): The supplied number

    Returns:
        str: The string, or an empty string if invalid
    """
    # Convert the number to hex, stripping the leading "0x"
    hex_string = hex(n)[2:]

    if not re.search(r"^[01a-f]+$", hex_string):
        # The hex string contains characters that cannot be matched
        return ""

    # Convert to upper case, and convert the 0 and 1 to O and I
    return hex_string.upper().replace("0", "O").replace("1", "I")


def main():
    """Convert command line input into parameters for the function and display result"""
    result = letter_only_hex(int(sys.argv[1]))
    print('"' + result + '"')


# Call main if run from the command line
if __name__ == "__main__":
    main()
