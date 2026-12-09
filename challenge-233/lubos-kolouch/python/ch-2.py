#!/usr/bin/env python3
"""Frequency Sort - Perl Weekly Challenge 233, Task 2."""

from __future__ import annotations

from collections import Counter
import unittest


def frequency_sort(ints: list[int]) -> list[int]:
    """Sort integers by ascending frequency, breaking ties by descending value."""
    frequency = Counter(ints)
    return sorted(ints, key=lambda x: (frequency[x], -x))


class TestFrequencySort(unittest.TestCase):
    """Unit tests for the frequency_sort function."""

    def test_examples(self) -> None:
        """Verify all challenge examples."""
        cases: list[tuple[list[int], list[int]]] = [
            ([1, 1, 2, 2, 2, 3], [3, 1, 1, 2, 2, 2]),
            ([2, 3, 1, 3, 2], [1, 3, 3, 2, 2]),
            ([-1, 1, -6, 4, 5, -6, 1, 4, 1], [5, -1, 4, 4, -6, -6, 1, 1, 1]),
        ]
        for ints, expected in cases:
            with self.subTest(ints=ints):
                self.assertEqual(frequency_sort(ints), expected)


if __name__ == "__main__":
    unittest.main()
