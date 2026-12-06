#!/usr/bin/env python3
"""Array Loops - Perl Weekly Challenge 236, Task 2."""

from __future__ import annotations

import unittest


def find_loops(ints: list[int]) -> int:
    """Count the number of disjoint permutation loops in the given array."""
    visited: set[int] = set()
    loop_count = 0

    for i in range(len(ints)):
        if i in visited:
            continue

        loop_count += 1
        current_index = i

        while current_index not in visited:
            visited.add(current_index)
            current_index = ints[current_index]

    return loop_count


class TestArrayLoops(unittest.TestCase):
    """Unit tests for the find_loops function."""

    def test_examples(self) -> None:
        """Verify all challenge examples."""
        cases: list[tuple[list[int], int]] = [
            ([4, 6, 3, 8, 15, 0, 13, 18, 7, 16, 14, 19, 17, 5, 11, 1, 12, 2, 9, 10], 3),
            ([0, 1, 13, 7, 6, 8, 10, 11, 2, 14, 16, 4, 12, 9, 17, 5, 3, 18, 15, 19], 6),
            ([9, 8, 3, 11, 5, 7, 13, 19, 12, 4, 14, 10, 18, 2, 16, 1, 0, 15, 6, 17], 1),
        ]
        for ints, expected in cases:
            with self.subTest(ints=ints):
                self.assertEqual(find_loops(ints), expected)


if __name__ == "__main__":
    unittest.main()
