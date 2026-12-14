#!/usr/bin/env python3
"""Vowel Extractor - Perl Weekly Challenge 404, Task 1."""

from __future__ import annotations

import unittest

_VOWELS = frozenset("aeiou")


def extract_consonants(text: str) -> str:
    """Filter out vowels (a, e, i, o, u) while preserving character order."""
    return "".join(ch for ch in text if ch not in _VOWELS)


class TestVowelExtractor(unittest.TestCase):
    """Unit tests for the extract_consonants function."""

    def test_examples(self) -> None:
        """Verify all challenge examples."""
        cases: list[tuple[str, str]] = [
            ("algorithm", "lgrthm"),
            ("uoiea", ""),
            ("rhythms", "rhythms"),
            ("baaabaa", "bb"),
            ("z", "z"),
        ]
        for text, expected in cases:
            with self.subTest(text=text):
                self.assertEqual(extract_consonants(text), expected)


if __name__ == "__main__":
    unittest.main()
