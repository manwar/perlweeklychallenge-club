#!/usr/bin/env python3

import unittest

def one_edit(s: str, t: str) -> str:
    ls, lt = len(s), len(t)
    if abs(ls - lt) > 1:
        return "false"

    i = j = edits = 0
    while i < ls and j < lt:
        if s[i] == t[j]:
            i += 1
            j += 1
        else:
            edits += 1
            if edits > 1:
                return "false"
            if ls >= lt:
                i += 1
            if lt >= ls:
                j += 1

    edits += (ls - i) + (lt - j)
    return "true" if edits == 1 else "false"

class TestOneEdit(unittest.TestCase):
    def test_examples(self):
        examples = [
            {"in": ["ab",   "acb" ], "out": "true" },
            {"in": ["1203", "1213"], "out": "true" },
            {"in": ["a",    ""    ], "out": "true" },
            {"in": ["cab",  "ad"  ], "out": "false"},
            {"in": ["abc",  "abc" ], "out": "false"},
        ]
        for ex in examples:
            self.assertEqual(one_edit(*ex["in"]), ex["out"])

if __name__ == "__main__":
    unittest.main()
