#!/usr/bin/env python3

import unittest

def balanced_number(num: str) -> str:
    d    = list(num)
    even = 0
    odd  = 0

    for i in range(len(d)):
        if i % 2 == 0:
            even += int(d[i])
        else:
            odd += int(d[i])

    return "true" if even == odd else "false"


class TestBalancedNumber(unittest.TestCase):
    def test_examples(self) -> None:
        examples = [
            {"in": "11",     "out": "true" },
            {"in": "4202",   "out": "true" },
            {"in": "25",     "out": "false"},
            {"in": "937186", "out": "false"},
            {"in": "998877", "out": "true" },
        ]
        for case in examples:
            with self.subTest(case=case):
                self.assertEqual(balanced_number(case["in"]), case["out"])

if __name__ == "__main__":
    unittest.main()
