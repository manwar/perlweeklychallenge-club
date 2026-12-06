#!/usr/bin/env python3

import unittest

def rotate_string(s: str, *directions: list[int]) -> str:
    length = len(s)
    if length == 0:
        return s

    net_left = 0
    for dir_, amt in directions:
        net_left += amt if dir_ == 0 else -amt

    shift = net_left % length
    return s[shift:] + s[:shift]

class TestRotateString(unittest.TestCase):
    def test_examples(self) -> None:
        examples = [
            (["hello",  [1,3],[0,3]],        "hello"),
            (["abcd",   [1,6]],              "cdab"),
            (["coding", [0,4],[1,2]],        "dingco"),
            (["planet", [0,11],[1,4],[0,2]], "netpla"),
            (["z",      [0,5],[1,9]],        "z"),
        ]
        for args, expected in examples:
            with self.subTest(args=args):
                s, *directions = args
                self.assertEqual(rotate_string(s, *directions), expected)

if __name__ == "__main__":
    unittest.main()
