#!/usr/bin/env python3
"""Remove One - Perl Weekly Challenge 235, Task 1."""

from __future__ import annotations

import unittest


def is_increasing(arr: list[int]) -> bool:
    """Check if a list is strictly increasing."""
    return all(arr[i] > arr[i - 1] for i in range(1, len(arr)))


def can_be_made_increasing(ints: list[int]) -> bool:
    """Check if removing one element can make the list strictly increasing."""
    for i in range(len(ints)):
        new_list = ints[:i] + ints[i + 1 :]
        if is_increasing(new_list):
            return True
    return False


class TestRemoveOne(unittest.TestCase):
    """Unit tests for the can_be_made_increasing function."""

    def test_examples(self) -> None:
        """Verify all challenge examples."""
        cases: list[tuple[list[int], bool]] = [
            ([0, 2, 9, 4, 6], True),
            ([5, 1, 3, 2], False),
            ([2, 2, 3], True),
        ]
        for ints, expected in cases:
            with self.subTest(ints=ints):
                self.assertEqual(can_be_made_increasing(ints), expected)


if __name__ == "__main__":
    unittest.main()
