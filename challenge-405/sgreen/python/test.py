#!/usr/bin/env python3

import unittest
ch_1 = __import__("ch-1")
ch_2 = __import__("ch-2")


class TestClass(unittest.TestCase):
    def test_ch_1(self):
        self.assertTrue(ch_1.single_character_delta("ab", "acb"))
        self.assertTrue(ch_1.single_character_delta("1203", "1213"))
        self.assertTrue(ch_1.single_character_delta("a", ""))
        self.assertFalse(ch_1.single_character_delta("cab", "ad"))
        self.assertFalse(ch_1.single_character_delta("abc", "abc"))

    def test_ch_2(self):
        self.assertEqual(ch_2.substr_counter("zzzz"), 10)
        self.assertEqual(ch_2.substr_counter("abcd"), 4)
        self.assertEqual(ch_2.substr_counter("xxyyxx"), 9)
        self.assertEqual(ch_2.substr_counter("bbbabbb"), 13)
        self.assertEqual(ch_2.substr_counter("m"), 1)


if __name__ == "__main__":
    unittest.main()
