#!/usr/bin/env python3

import unittest

def letter_only_hex(expr: str) -> str:
    hex_str = f"{int(expr):X}"
    if any(ch in "23456789" for ch in hex_str):
        return ""
    return hex_str.translate(str.maketrans({"0": "O", "1": "I"}))

class TestLetterOnlyHex(unittest.TestCase):
    def test_examples(self) -> None:
        examples = [
            ("16", "IO"),
            ("10", "A"),
            ("2748", "ABC"),
            ("4098", ""),
            ("68719476735", "FFFFFFFFF"),
        ]
        for inp, expected in examples:
            with self.subTest(inp=inp):
                self.assertEqual(letter_only_hex(inp), expected)

if __name__ == "__main__":
    unittest.main()
