#!/usr/bin/env python3

import re
import unittest

def uniform_substrings(s: str) -> int:
    total = 0
    for m in re.finditer(r"(.)\1*", s):
        k = len(m.group(0))
        total += k * (k + 1) // 2
    return total

class TestUniformSubstrings(unittest.TestCase):
    def test_examples(self):
        examples = [
            {"in": "zzzz",    "out": 10},
            {"in": "abcd",    "out": 4 },
            {"in": "xxyyzz",  "out": 9 },
            {"in": "bbbabbb", "out": 13},
            {"in": "m",       "out": 1 },
        ]
        for ex in examples:
            self.assertEqual(uniform_substrings(ex["in"]), ex["out"])

if __name__ == "__main__":
    unittest.main()
