#!/usr/bin/env python3
"""Persistence Sort - Perl Weekly Challenge 238, Task 2."""

from __future__ import annotations

import math
import unittest


def persistence_steps(num: int) -> int:
    """Return the multiplicative persistence steps of a non-negative integer."""
    steps = 0
    while num >= 10:
        num = math.prod(int(digit) for digit in str(num))
        steps += 1
    return steps


def persistence_sort(nums: list[int]) -> list[int]:
    """Sort integers by multiplicative persistence steps, then by value."""
    return sorted(nums, key=lambda x: (persistence_steps(x), x))


class TestPersistenceSort(unittest.TestCase):
    """Unit tests for the persistence_sort function."""

    def test_cases(self) -> None:
        """Verify all challenge examples."""
        cases: list[tuple[list[int], list[int]]] = [
            ([15, 99, 1, 34], [1, 15, 34, 99]),
            ([50, 25, 33, 22], [22, 33, 50, 25]),
        ]
        for nums, expected in cases:
            with self.subTest(nums=nums):
                self.assertEqual(persistence_sort(nums), expected)


if __name__ == "__main__":
    unittest.main()
