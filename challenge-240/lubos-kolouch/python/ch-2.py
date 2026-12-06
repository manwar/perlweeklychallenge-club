#!/usr/bin/env python3
"""Build Array - Perl Weekly Challenge 240, Task 2."""

from __future__ import annotations

import unittest


def create_new_array(old: list[int]) -> list[int]:
    """Return a new list where new[i] = old[old[i]] for each index i."""
    return [old[old[i]] for i in range(len(old))]


class TestCreateNewArray(unittest.TestCase):
    """Unit tests for the create_new_array function."""

    def test_cases(self) -> None:
        """Verify all challenge examples."""
        cases: list[tuple[list[int], list[int]]] = [
            ([0, 2, 1, 5, 3, 4], [0, 1, 2, 4, 5, 3]),
            ([5, 0, 1, 2, 3, 4], [4, 5, 0, 1, 2, 3]),
        ]
        for old, expected in cases:
            with self.subTest(old=old):
                self.assertEqual(create_new_array(old), expected)


if __name__ == "__main__":
    unittest.main()
