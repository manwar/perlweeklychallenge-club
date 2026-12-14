#!/usr/bin/env python3

import unittest

EXAMPLES = [
    {"in": "algorithm", "out": "lgrthm" },
    {"in": "uoiea",     "out": ""       },
    {"in": "rhythms",   "out": "rhythms"},
    {"in": "baaabaa",   "out": "bb"     },
    {"in": "z",         "out": "z"      },
]

def remove_vowels(s: str) -> str:
    return s.translate(str.maketrans("", "", "aeiou"))

class TestRemoveVowels(unittest.TestCase):
    def test_examples(self):
        for ex in EXAMPLES:
            self.assertEqual(remove_vowels(ex["in"]), ex["out"])

if __name__ == "__main__":
    unittest.main()
