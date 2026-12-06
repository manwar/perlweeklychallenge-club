#!/usr/bin/env python3
"""Duplicate Zeros - Perl Weekly Challenge 235, Task 2."""

from __future__ import annotations

import unittest


def duplicate_zeros(ints: list[int]) -> list[int]:
    """Duplicate each zero in the list and shift remaining elements right."""
    arr = list(ints)
    zeros = arr.count(0)

    i = len(arr) - 1
    while i >= 0 and zeros > 0:
        if i + zeros < len(arr):
            arr[i + zeros] = arr[i]
        if arr[i] == 0:
            zeros -= 1
            if i + zeros < len(arr):
                arr[i + zeros] = 0
        i -= 1

    return arr


class TestDuplicateZeros(unittest.TestCase):
    """Unit tests for the duplicate_zeros function."""

    def test_examples(self) -> None:
        """Verify all challenge examples."""
        cases: list[tuple[list[int], list[int]]] = [
            ([1, 0, 2, 3, 0, 4, 5, 0], [1, 0, 0, 2, 3, 0, 0, 4]),
            ([1, 2, 3], [1, 2, 3]),
            ([0, 3, 0, 4, 5], [0, 0, 3, 0, 0]),
        ]
        for ints, expected in cases:
            with self.subTest(ints=ints):
                self.assertEqual(duplicate_zeros(ints), expected)


if __name__ == "__main__":
    unittest.main()
