#!/usr/bin/env python3
"""Odd Letters, Perl Weekly Challenge 403 task 1."""

from __future__ import annotations

from collections.abc import Sequence
import sys
import unittest

WORDS: tuple[str, ...] = (
    "zero",
    "one",
    "two",
    "three",
    "four",
    "five",
    "six",
    "seven",
    "eight",
    "nine",
)


def odd_letters(number: str) -> int:
    """Count letters occurring an odd number of times in the digit words."""
    if (
        not number
        or not number.isascii()
        or not number.isdigit()
        or set(number) == {"0"}
    ):
        raise ValueError("number must be a positive integer written with digits")
    odd: set[str] = set()
    for digit in number:
        for letter in WORDS[int(digit)]:
            if letter in odd:
                odd.remove(letter)
            else:
                odd.add(letter)
    return len(odd)


class TestOddLetters(unittest.TestCase):
    """Examples from the challenge."""

    def test_examples(self) -> None:
        """Check all five published examples."""
        for number, expected in (
            ("5", 4),
            ("33", 0),
            ("12", 4),
            ("204", 7),
            ("123", 5),
        ):
            with self.subTest(number=number):
                self.assertEqual(odd_letters(number), expected)


def main(argv: Sequence[str] | None = None) -> None:
    """Run tests without arguments, or solve one supplied integer."""
    args = list(sys.argv[1:] if argv is None else argv)
    if args:
        print(f"Output: {odd_letters(args[0])}")
    else:
        unittest.main(argv=[sys.argv[0]])


if __name__ == "__main__":
    main()
