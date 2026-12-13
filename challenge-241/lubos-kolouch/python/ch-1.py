#!/usr/bin/env python3
"""Arithmetic Triplets - Perl Weekly Challenge 241, Task 1."""

from __future__ import annotations

import unittest


def count_arithmetic_triplets(nums: list[int], diff: int) -> int:
    """Return the count of unique arithmetic triplets in nums with difference diff."""
    count = 0
    nums_set = set(nums)

    for num in nums:
        if num + diff in nums_set and num - diff in nums_set:
            count += 1

    return count


class TestArithmeticTriplets(unittest.TestCase):
    """Unit tests for the count_arithmetic_triplets function."""

    def test_examples(self) -> None:
        """Verify all challenge examples."""
        cases: list[tuple[list[int], int, int]] = [
            ([0, 1, 4, 6, 7, 10], 3, 2),
            ([4, 5, 6, 7, 8, 9], 2, 2),
        ]
        for nums, diff, expected in cases:
            with self.subTest(nums=nums, diff=diff):
                self.assertEqual(count_arithmetic_triplets(nums, diff), expected)


if __name__ == "__main__":
    unittest.main()
