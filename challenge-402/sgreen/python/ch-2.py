#!/usr/bin/env python3

"""Simon's solution to task 2 of The Weekly Challenge"""

import sys


def circular_string_rotations(input_string: str, directions: list[list[int]]) -> str:
    """
    Apply the sequence of left and right rotations to the given string and
    return the final string. The directions list is in the form [direction,
    amount]. The direction 0 is left shift and direction 1 is right shift.

    Params:
        input_string (str): The supplied string
        directions (list[list[int]]): The directions list. The first value is left or right (0 or 1), and the second value is the number of places.

    Returns:
        str: The final string
    """
    # Calculate the final number of moves to the right
    str_len = len(input_string)
    final_moves = sum(0 - d[1] if d[0] else d[1] for d in directions) % str_len

    # Return the shifted string
    return input_string[final_moves:] + input_string[:final_moves]


def main():
    """Convert command line input into parameters for the function and display result"""
    # Convert input into integers
    directions = [
        [int(sys.argv[n]), int(sys.argv[n + 1])] for n in range(2, len(sys.argv), 2)
    ]
    result = circular_string_rotations(sys.argv[1], directions)
    print(result)


# Call main if run from the command line
if __name__ == "__main__":
    main()
