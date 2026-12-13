#!/usr/bin/env python3
"""Unequal Triplets - Perl Weekly Challenge 234, Task 2."""

from __future__ import annotations

from collections import Counter
from itertools import combinations
import unittest


def unequal_triplets(ints: list[int]) -> int:
    """Return the number of pairwise unequal triplets in the given list."""
    freq = Counter(ints)
    return sum(freq[a] * freq[b] * freq[c] for a, b, c in combinations(freq.keys(), 3))


class TestUnequalTriplets(unittest.TestCase):
    """Unit tests for the unequal_triplets function."""

    def test_examples(self) -> None:
        """Verify all challenge examples."""
        cases: list[tuple[list[int], int]] = [
            ([4, 4, 2, 4, 3], 3),
            ([1, 1, 1, 1, 1], 0),
            ([4, 7, 1, 10, 7, 4, 1, 1], 28),
        ]
        for ints, expected in cases:
            with self.subTest(ints=ints):
                self.assertEqual(unequal_triplets(ints), expected)


if __name__ == "__main__":
    unittest.main()
