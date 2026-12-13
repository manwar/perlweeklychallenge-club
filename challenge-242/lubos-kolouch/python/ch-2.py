#!/usr/bin/env python3
"""Flip Matrix - Perl Weekly Challenge 242, Task 2."""

from __future__ import annotations

import unittest


def flip_matrix(matrix: list[list[int]]) -> list[list[int]]:
    """Flip the matrix by reversing each row and inverting each bit."""
    return [[1 - element for element in reversed(row)] for row in matrix]


class TestFlipMatrix(unittest.TestCase):
    """Unit tests for the flip_matrix function."""

    def test_examples(self) -> None:
        """Verify all challenge examples."""
        cases: list[tuple[list[list[int]], list[list[int]]]] = [
            (
                [[1, 1, 0], [1, 0, 1], [0, 0, 0]],
                [[1, 0, 0], [0, 1, 0], [1, 1, 1]],
            ),
            (
                [[1, 1, 0, 0], [1, 0, 0, 1], [0, 1, 1, 1], [1, 0, 1, 0]],
                [[1, 1, 0, 0], [0, 1, 1, 0], [0, 0, 0, 1], [1, 0, 1, 0]],
            ),
        ]
        for matrix, expected in cases:
            with self.subTest(matrix=matrix):
                self.assertEqual(flip_matrix(matrix), expected)


if __name__ == "__main__":
    unittest.main()
