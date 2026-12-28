#!/usr/bin/env python3

import unittest

EXAMPLES = [
    {"in": "aa",   "out": "true" },
    {"in": "az",   "out": "false"},
    {"in": "fcba", "out": "true" },
    {"in": "aaaa", "out": "true" },
    {"in": "abed", "out": "false"},
]

def can_split_equal_score(s: str) -> str:
    v = [ord(ch) - 96 for ch in s]
    if len(v) < 2:
        return "false"

    total = 0
    for val in v:
        total += val

    left = 0
    for i in range(len(v) - 1):
        left += v[i]
        if left * 2 == total:
            return "true"
    return "false"

class TestCanSplitEqualScore(unittest.TestCase):
    def test_examples(self):
        for ex in EXAMPLES:
            self.assertEqual(can_split_equal_score(ex["in"]), ex["out"])

if __name__ == "__main__":
    unittest.main()
