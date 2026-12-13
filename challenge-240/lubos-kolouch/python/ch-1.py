#!/usr/bin/env python3
"""Acronym - Perl Weekly Challenge 240, Task 1."""

from __future__ import annotations

import unittest


def is_acronym(chk: str, words: list[str]) -> bool:
    """Return True if chk matches the case-insensitive acronym of words."""
    acronym = "".join(word[0].lower() for word in words)
    return acronym == chk.lower()


class TestIsAcronym(unittest.TestCase):
    """Unit tests for the is_acronym function."""

    def test_cases(self) -> None:
        """Verify all challenge examples."""
        cases: list[tuple[str, list[str], bool]] = [
            ("ppp", ["Perl", "Python", "Pascal"], True),
            ("rp", ["Perl", "Raku"], False),
            ("oac", ["Oracle", "Awk", "C"], True),
        ]
        for chk, words, expected in cases:
            with self.subTest(chk=chk, words=words):
                self.assertEqual(is_acronym(chk, words), expected)


if __name__ == "__main__":
    unittest.main()
