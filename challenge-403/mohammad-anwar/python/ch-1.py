#!/usr/bin/env python3

import unittest

def odd_letter_count(n: int) -> int:
    words = [
        "zero",
        "one",
        "two",
        "three",
        "four",
        "five",
        "six",
        "seven",
        "eight",
        "nine",
    ]
    text = "".join(words[int(ch)] for ch in str(n))

    freq: dict[str, int] = {}
    for ch in text:
        freq[ch] = freq.get(ch, 0) + 1

    return sum(1 for count in freq.values() if count % 2 == 1)

class TestOddLetterCount(unittest.TestCase):
    def test_examples(self) -> None:
        examples = [
            {"in": 5,   "out": 4},
            {"in": 33,  "out": 0},
            {"in": 12,  "out": 4},
            {"in": 204, "out": 7},
            {"in": 123, "out": 5},
        ]
        for case in examples:
            with self.subTest(case=case):
                self.assertEqual(odd_letter_count(case["in"]), case["out"])

if __name__ == "__main__":
    unittest.main()
