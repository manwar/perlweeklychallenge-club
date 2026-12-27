#!/usr/bin/env python3
"""Single Character Delta - Perl Weekly Challenge 405, Task 1."""

from __future__ import annotations

import unittest


def single_character_delta(source: str, target: str) -> bool:
    """Return True if source becomes target with exactly one edit."""
    if abs(len(source) - len(target)) > 1:
        return False

    if len(source) == len(target):
        diffs = sum(1 for a, b in zip(source, target) if a != b)
        return diffs == 1

    shorter, longer = (
        (source, target) if len(source) < len(target) else (target, source)
    )
    i = j = 0
    skipped = False
    while i < len(shorter):
        if shorter[i] == longer[j]:
            i += 1
            j += 1
        else:
            if skipped:
                return False
            skipped = True
            j += 1
    return True


class TestSingleCharacterDelta(unittest.TestCase):
    """Unit tests for the single_character_delta function."""

    def test_examples(self) -> None:
        """Verify all challenge examples."""
        cases: list[tuple[str, str, bool]] = [
            ("ab", "acb", True),
            ("1203", "1213", True),
            ("a", "", True),
            ("cab", "ad", False),
            ("abc", "abc", False),
        ]
        for source, target, expected in cases:
            with self.subTest(source=source, target=target):
                self.assertEqual(single_character_delta(source, target), expected)


if __name__ == "__main__":
    unittest.main()
