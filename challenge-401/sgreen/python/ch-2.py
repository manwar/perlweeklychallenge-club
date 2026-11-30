#!/usr/bin/env python3

"""Simon's solution to task 2 of The Weekly Challenge"""

from collections import Counter
from dataclasses import dataclass
import sys


@dataclass
class WordNumber:
    """English numbers as a word, its unique letter, and the number"""

    word: str
    unique_letter: str
    number: int


def reconstruct_digits(input_string: str) -> str:
    """
    Return the digits in ascending order from a string containing an
    out-of-order English representation of digits 0-9.

    Params:
        input_string (str): The supplied string.

    Returns:
        str: The numbers in ascending order.
    """
    words = [
        # First round
        WordNumber("eight", "g", 8),
        WordNumber("four", "u", 4),
        WordNumber("two", "w", 2),
        WordNumber("six", "x", 6),
        WordNumber("zero", "z", 0),
        # Second round
        WordNumber("five", "f", 5),
        WordNumber("three", "h", 3),
        WordNumber("seven", "s", 7),
        # Third round
        WordNumber("nine", "i", 9),
        WordNumber("one", "o", 1),
    ]

    # Get the frequency of all letters
    letter_freq = Counter(input_string)
    solution = []

    for wn in words:
        # How many times does the unique letter appear
        occurrences = letter_freq[wn.unique_letter]
        if occurrences > 0:
            solution.extend(str(wn.number) * occurrences)
            # Remove the number of letters
            for letter in wn.word:
                letter_freq[letter] -= occurrences

    # Check we have used all the letters, and not too many
    if any(letter_freq.values()):
        raise ValueError(f"Cannot find solution {letter_freq}")

    # Return the string sorted numerically
    return "".join(sorted(solution))


def main():
    """Convert command line input into parameters for the function and display result"""
    result = reconstruct_digits(sys.argv[1])
    print(result)


# Call main if run from the command line
if __name__ == "__main__":
    main()
