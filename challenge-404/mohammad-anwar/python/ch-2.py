#!/usr/bin/env python3

import unittest

LAYOUT = "qwertyuiopasdfghjklzxcvbnm"
POS    = {ch: i for i, ch in enumerate(LAYOUT)}

EXAMPLES = [
    {"in": "top",  "out": 9 },
    {"in": "reed", "out": 14},
    {"in": "",     "out": 0 },
    {"in": "q",    "out": 0 },
    {"in": "m",    "out": 25},
]

def typing_distance(s: str) -> int:
    curr = 0
    dist = 0
    for ch in s:
        nxt = POS[ch]
        dist += abs(curr - nxt)
        curr = nxt
    return dist

class TestTypingDistance(unittest.TestCase):
    def test_examples(self):
        for ex in EXAMPLES:
            self.assertEqual(typing_distance(ex["in"]), ex["out"])


if __name__ == "__main__":
    unittest.main()
