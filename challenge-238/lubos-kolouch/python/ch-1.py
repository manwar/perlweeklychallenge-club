#!/usr/bin/env python3
"""Running Sum - Perl Weekly Challenge 238, Task 1."""

from __future__ import annotations

from itertools import accumulate
import unittest


def running_sum(nums: list[int]) -> list[int]:
    """Return the running sum of the given list of integers."""
    return list(accumulate(nums))


class TestRunningSum(unittest.TestCase):
    """Unit tests for the running_sum function."""

    def test_cases(self) -> None:
        """Verify all challenge examples."""
        cases: list[tuple[list[int], list[int]]] = [
            ([1, 2, 3, 4, 5], [1, 3, 6, 10, 15]),
            ([1, 1, 1, 1, 1], [1, 2, 3, 4, 5]),
            ([0, -1, 1, 2], [0, -1, 0, 2]),
        ]
        for nums, expected in cases:
            with self.subTest(nums=nums):
                self.assertEqual(running_sum(nums), expected)


if __name__ == "__main__":
    unittest.main()
