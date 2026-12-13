#!/usr/bin/env python3
"""Letters Only Hex - Perl Weekly Challenge 402, Task 1."""

from __future__ import annotations

import unittest

_VALID_CHARS = set("ABCDEFIO")


def letters_only_hex(expr: str) -> str:
    """Convert decimal string to uppercase hex, map 0->O, 1->I, validate characters."""
    val = int(expr)
    hex_str = f"{val:X}"
    transformed = hex_str.replace("0", "O").replace("1", "I")

    if all(ch in _VALID_CHARS for ch in transformed):
        return transformed

    return ""


class TestLettersOnlyHex(unittest.TestCase):
    """Unit tests for the letters_only_hex function."""

    def test_examples(self) -> None:
        """Verify all challenge examples."""
        cases: list[tuple[str, str]] = [
            ("16", "IO"),
            ("10", "A"),
            ("2748", "ABC"),
            ("4098", ""),
        ]
        for expr, expected in cases:
            with self.subTest(expr=expr):
                self.assertEqual(letters_only_hex(expr), expected)


if __name__ == "__main__":
    unittest.main()
