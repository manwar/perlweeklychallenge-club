#!/usr/bin/env python3
"""Substring Counter - Perl Weekly Challenge 405, Task 2."""

from __future__ import annotations

import itertools
import unittest


def substring_counter(text: str) -> int:
    """Count contiguous non-empty substrings of identical characters."""
    return sum(
        run * (run + 1) // 2
        for run in (len(list(group)) for _, group in itertools.groupby(text))
    )


class TestSubstringCounter(unittest.TestCase):
    """Unit tests for the substring_counter function."""

    def test_examples(self) -> None:
        """Verify all challenge examples."""
        cases: list[tuple[str, int]] = [
            ("zzzz", 10),
            ("abcd", 4),
            ("xxyyxx", 9),
            ("bbbabbb", 13),
            ("m", 1),
        ]
        for text, expected in cases:
            with self.subTest(text=text):
                self.assertEqual(substring_counter(text), expected)


if __name__ == "__main__":
    unittest.main()
