#!/usr/bin/env python3
"""Circular String Rotations - Perl Weekly Challenge 402, Task 2."""

from __future__ import annotations

import unittest


def circular_rotations(s: str, directions: list[list[int]]) -> str:
    """Apply sequence of circular rotations to string s."""
    n = len(s)
    if n <= 1:
        return s

    net_shift = 0
    for direction, amount in directions:
        if direction == 1:
            net_shift += amount
        else:
            net_shift -= amount

    r = net_shift % n
    if r == 0:
        return s

    return s[-r:] + s[:-r]


class TestCircularRotations(unittest.TestCase):
    """Unit tests for circular_rotations function."""

    def test_examples(self) -> None:
        """Verify all challenge examples."""
        cases: list[tuple[str, list[list[int]], str]] = [
            ("hello", [[1, 3], [0, 3]], "hello"),
            ("abcd", [[1, 6]], "cdab"),
            ("coding", [[0, 4], [1, 2]], "dingco"),
            ("planet", [[0, 11], [1, 4], [0, 2]], "netpla"),
            ("z", [[0, 5], [1, 9]], "z"),
            ("jubilee", [[0, 12], [1, 3], [0, 9]], "leejubi"),
        ]
        for s, directions, expected in cases:
            with self.subTest(s=s, directions=directions):
                self.assertEqual(circular_rotations(s, directions), expected)


if __name__ == "__main__":
    unittest.main()
