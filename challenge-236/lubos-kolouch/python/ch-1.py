#!/usr/bin/env python3
"""Exact Change - Perl Weekly Challenge 236, Task 1."""

from __future__ import annotations

import unittest


def can_sell_with_exact_change(bills: list[int]) -> bool:
    """Return True if every $5 juice customer can be given exact change."""
    five = 0
    ten = 0

    for bill in bills:
        if bill == 5:
            five += 1
        elif bill == 10:
            if five == 0:
                return False
            five -= 1
            ten += 1
        else:
            if ten > 0 and five > 0:
                ten -= 1
                five -= 1
            elif five >= 3:
                five -= 3
            else:
                return False

    return True


class TestExactChange(unittest.TestCase):
    """Unit tests for the can_sell_with_exact_change function."""

    def test_examples(self) -> None:
        """Verify all challenge examples."""
        cases: list[tuple[list[int], bool]] = [
            ([5, 5, 5, 10, 20], True),
            ([5, 5, 10, 10, 20], False),
            ([5, 5, 5, 20], True),
        ]
        for bills, expected in cases:
            with self.subTest(bills=bills):
                self.assertEqual(can_sell_with_exact_change(bills), expected)


if __name__ == "__main__":
    unittest.main()
