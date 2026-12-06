#!/usr/bin/env python3

import unittest
ch_1 = __import__("ch-1")
ch_2 = __import__("ch-2")


class TestClass(unittest.TestCase):
    def test_ch_1(self):
        self.assertEqual(ch_1.letter_only_hex(16), "IO")
        self.assertEqual(ch_1.letter_only_hex(10), "A")
        self.assertEqual(ch_1.letter_only_hex(2748), "ABC")
        self.assertEqual(ch_1.letter_only_hex(4098), "")
        self.assertEqual(ch_1.letter_only_hex(68719476735), "FFFFFFFFF")

    def test_ch_2(self):
        self.assertEqual(ch_2.circular_string_rotations("hello", [[1, 3], [0, 3]]), "hello")
        self.assertEqual(ch_2.circular_string_rotations("abcd", [[1, 6]]), "cdab")
        self.assertEqual(ch_2.circular_string_rotations("coding", [[0, 4], [1, 2]]), "dingco")
        self.assertEqual(ch_2.circular_string_rotations("planet", [[0, 11], [1, 4], [0, 2]]), "netpla")
        self.assertEqual(ch_2.circular_string_rotations("z", [[0, 5], [1, 9]]), "z")
        self.assertEqual(ch_2.circular_string_rotations("jubilee", [[0, 12], [1, 3], [0, 9]]), "leejubi")


if __name__ == "__main__":
    unittest.main()
