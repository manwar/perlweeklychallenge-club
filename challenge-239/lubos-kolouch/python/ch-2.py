#!/usr/bin/env python3
"""Consistent Strings - Perl Weekly Challenge 239, Task 2."""

from __future__ import annotations

import unittest


def count_consistent_strings(strings: list[str], allowed: str) -> int:
    """Return the count of strings whose characters all appear in allowed."""
    allowed_set = set(allowed)
    return sum(1 for s in strings if all(ch in allowed_set for ch in s))


class TestConsistentStrings(unittest.TestCase):
    """Unit tests for the count_consistent_strings function."""

    def test_cases(self) -> None:
        """Verify all challenge examples."""
        cases: list[tuple[list[str], str, int]] = [
            (["ad", "bd", "aaab", "baa", "badab"], "ab", 2),
            (["a", "b", "c", "ab", "ac", "bc", "abc"], "abc", 7),
            (["cc", "acd", "b", "ba", "bac", "bad", "ac", "d"], "cad", 4),
        ]
        for strings, allowed, expected in cases:
            with self.subTest(strings=strings, allowed=allowed):
                self.assertEqual(count_consistent_strings(strings, allowed), expected)


if __name__ == "__main__":
    unittest.main()
