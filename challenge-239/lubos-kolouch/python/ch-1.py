#!/usr/bin/env python3
"""Same String - Perl Weekly Challenge 239, Task 1."""

from __future__ import annotations

import unittest


def same_string(arr1: list[str], arr2: list[str]) -> bool:
    """Return True if concatenating arr1 equals concatenating arr2."""
    return "".join(arr1) == "".join(arr2)


class TestSameString(unittest.TestCase):
    """Unit tests for the same_string function."""

    def test_cases(self) -> None:
        """Verify all challenge examples."""
        cases: list[tuple[list[str], list[str], bool]] = [
            (["ab", "c"], ["a", "bc"], True),
            (["ab", "c"], ["ac", "b"], False),
            (["ab", "cd", "e"], ["abcde"], True),
        ]
        for arr1, arr2, expected in cases:
            with self.subTest(arr1=arr1, arr2=arr2):
                self.assertEqual(same_string(arr1, arr2), expected)


if __name__ == "__main__":
    unittest.main()
