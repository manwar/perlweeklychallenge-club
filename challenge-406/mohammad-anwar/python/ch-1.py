#!/usr/bin/env python3

import re
import unittest

EXAMPLES = [
    {"in": "dig",                  "out": "d1g" },
    {"in": "internationalization", "out": "i18n"},
    {"in": "weekly",               "out": "w4y" },
    {"in": "perl",                 "out": "p2l" },
    {"in": "challenge",            "out": "c7e" },
]

def abbreviate(s: str) -> str:
    return re.sub(r"^(.)(.+)(.)$", lambda m: f"{m.group(1)}{len(m.group(2))}{m.group(3)}", s)

class TestAbbreviate(unittest.TestCase):
    def test_examples(self):
        for ex in EXAMPLES:
            self.assertEqual(abbreviate(ex["in"]), ex["out"])

if __name__ == "__main__":
    unittest.main()
