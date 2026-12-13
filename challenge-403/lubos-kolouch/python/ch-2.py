#!/usr/bin/env python3
"""Balanced Number, Perl Weekly Challenge 403 task 2."""

from __future__ import annotations

from collections.abc import Sequence
import sys
import unittest


def is_balanced(number: str) -> bool:
    """Return whether even and odd zero-based positions have equal sums."""
    if not number or not number.isascii() or not number.isdigit():
        raise ValueError("number must be a non-empty string of digits")
    even_sum = sum(int(digit) for index, digit in enumerate(number) if index % 2 == 0)
    odd_sum = sum(int(digit) for index, digit in enumerate(number) if index % 2 == 1)
    return even_sum == odd_sum


class TestBalancedNumber(unittest.TestCase):
    """Examples from the challenge."""

    def test_examples(self) -> None:
        """Check all four published examples."""
        for number, expected in (
            ("11", True),
            ("4202", True),
            ("25", False),
            ("937186", False),
        ):
            with self.subTest(number=number):
                self.assertEqual(is_balanced(number), expected)


def main(argv: Sequence[str] | None = None) -> None:
    """Run tests without arguments, or classify one supplied digit string."""
    args = list(sys.argv[1:] if argv is None else argv)
    if args:
        print(f"Output: {str(is_balanced(args[0])).lower()}")
    else:
        unittest.main(argv=[sys.argv[0]])


if __name__ == "__main__":
    main()
