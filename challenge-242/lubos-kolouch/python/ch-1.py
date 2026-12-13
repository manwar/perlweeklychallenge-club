#!/usr/bin/env python3
"""Missing Members - Perl Weekly Challenge 242, Task 1."""

from __future__ import annotations

import unittest


def find_missing_members(
    arr1: list[int], arr2: list[int]
) -> tuple[list[int], list[int]]:
    """Return sorted unique elements missing from each other's array."""
    set_arr1 = set(arr1)
    set_arr2 = set(arr2)

    missing_in_arr2 = sorted(set_arr1 - set_arr2)
    missing_in_arr1 = sorted(set_arr2 - set_arr1)

    return missing_in_arr2, missing_in_arr1


class TestMissingMembers(unittest.TestCase):
    """Unit tests for the find_missing_members function."""

    def test_examples(self) -> None:
        """Verify all challenge examples."""
        cases: list[tuple[list[int], list[int], tuple[list[int], list[int]]]] = [
            ([1, 2, 3], [2, 4, 6], ([1, 3], [4, 6])),
            ([1, 2, 3, 3], [1, 1, 2, 2], ([3], [])),
        ]
        for arr1, arr2, expected in cases:
            with self.subTest(arr1=arr1, arr2=arr2):
                self.assertEqual(find_missing_members(arr1, arr2), expected)


if __name__ == "__main__":
    unittest.main()
