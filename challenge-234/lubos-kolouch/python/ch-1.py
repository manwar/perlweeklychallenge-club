#!/usr/bin/env python3
"""Common Characters - Perl Weekly Challenge 234, Task 1."""

from __future__ import annotations

from collections import Counter
import unittest


def common_characters(words: list[str]) -> list[str]:
    """Return all characters that appear in every word, including duplicates."""
    if not words:
        return []

    counts = [Counter(word) for word in words]
    result: list[str] = []
    seen: set[str] = set()
    for char in words[0]:
        if char in seen:
            continue
        seen.add(char)
        min_count = min(count[char] for count in counts)
        result.extend([char] * min_count)

    return result


class TestCommonCharacters(unittest.TestCase):
    """Unit tests for the common_characters function."""

    def test_examples(self) -> None:
        """Verify all challenge examples."""
        cases: list[tuple[list[str], list[str]]] = [
            (["java", "javascript", "julia"], ["j", "a"]),
            (["bella", "label", "roller"], ["e", "l", "l"]),
            (["cool", "lock", "cook"], ["c", "o"]),
        ]
        for words, expected in cases:
            with self.subTest(words=words):
                self.assertEqual(common_characters(words), expected)


if __name__ == "__main__":
    unittest.main()
