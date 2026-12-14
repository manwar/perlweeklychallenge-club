#!/usr/bin/env python3
"""Total Distance - Perl Weekly Challenge 404, Task 2."""

from __future__ import annotations

import unittest

_LAYOUT = "qwertyuiopasdfghjklzxcvbnm"
_POS: dict[str, int] = {ch: idx for idx, ch in enumerate(_LAYOUT)}


def total_distance(text: str) -> int:
    """Compute total pointer travel distance from index 0 on QWERTY layout."""
    pos = 0
    total = 0

    for ch in text:
        next_pos = _POS[ch]
        total += abs(pos - next_pos)
        pos = next_pos

    return total


class TestTotalDistance(unittest.TestCase):
    """Unit tests for the total_distance function."""

    def test_examples(self) -> None:
        """Verify all challenge examples."""
        cases: list[tuple[str, int]] = [
            ("top", 9),
            ("reed", 14),
            ("zap", 29),
            ("qqq", 0),
            ("wer", 3),
        ]
        for text, expected in cases:
            with self.subTest(text=text):
                self.assertEqual(total_distance(text), expected)


if __name__ == "__main__":
    unittest.main()
