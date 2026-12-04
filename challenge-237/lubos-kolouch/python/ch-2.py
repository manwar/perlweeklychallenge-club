#!/usr/bin/env python3
"""Maximise Greatness - Perl Weekly Challenge 237, Task 2."""

from __future__ import annotations

import unittest


def maximise_greatness(nums: list[int]) -> int:
    """Return the maximum number of indices i where perm[i] > nums[i]."""
    sorted_nums = sorted(nums)
    i = 0

    for val in sorted_nums:
        if val > sorted_nums[i]:
            i += 1

    return i


class TestMaximiseGreatness(unittest.TestCase):
    """Unit tests for the maximise_greatness function."""

    def test_examples(self) -> None:
        """Verify all challenge examples."""
        cases: list[tuple[list[int], int]] = [
            ([1, 3, 5, 2, 1, 3, 1], 4),
            ([1, 2, 3, 4], 3),
        ]
        for nums, expected in cases:
            with self.subTest(nums=nums):
                self.assertEqual(maximise_greatness(nums), expected)


if __name__ == "__main__":
    unittest.main()
