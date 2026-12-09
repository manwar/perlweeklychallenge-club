#!/usr/bin/env python3
"""Similar Words - Perl Weekly Challenge 233, Task 1."""

from __future__ import annotations

from collections import Counter
import unittest


def similar_words(words: list[str]) -> int:
    """Count pairs of words that consist of the exact same set of characters."""
    set_counts = Counter(frozenset(word) for word in words)
    return sum(v * (v - 1) // 2 for v in set_counts.values())


class TestSimilarWords(unittest.TestCase):
    """Unit tests for the similar_words function."""

    def test_examples(self) -> None:
        """Verify all challenge examples."""
        cases: list[tuple[list[str], int]] = [
            (["aba", "aabb", "abcd", "bac", "aabc"], 2),
            (["aabb", "ab", "ba"], 3),
            (["nba", "cba", "dba"], 0),
        ]
        for words, expected in cases:
            with self.subTest(words=words):
                self.assertEqual(similar_words(words), expected)


if __name__ == "__main__":
    unittest.main()
