#!/usr/bin/env python3

"""Simon's solution to task 1 of The Weekly Challenge"""

import sys


def single_character_delta(source: str, target: str) -> bool:
    """
    Determine if you can transform source into target using exactly one of
    the following operations.

    Insert: add one character into $source to form $target
    Delete: Remove one character from $source to form $target
    Replace: Change one character in $source to a different character to form $target

    Params:
        source (str): The source string
        target (str): The target string

    Returns:
        bool: Whether the conversion can be done with one of the allowed operations
    """
    length_diff = len(target) - len(source)
    if length_diff == 0:
        # Count the letters that are different
        letter_diff = sum(1 for i in range(len(source)) if source[i] != target[i])
        return letter_diff == 1
    elif abs(length_diff) == 1:
        # See if removing any character of the longer string equates to the
        #  shorter one
        short_str, long_str = (source, target) if length_diff == 1 else (target, source)
        return any(
            short_str == long_str[:i] + long_str[i + 1 :] for i in range(len(long_str))
        )

    # The length differs by more than 1 character
    return False


def main():
    """Convert command line input into parameters for the function and display result"""
    result = single_character_delta(sys.argv[1], sys.argv[2])
    print("true" if result else "false")


# Call main if run from the command line
if __name__ == "__main__":
    main()
