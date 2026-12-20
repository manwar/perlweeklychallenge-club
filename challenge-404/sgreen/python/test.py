#!/usr/bin/env python3

import unittest

ch_1 = __import__("ch-1")
ch_2 = __import__("ch-2")


class TestClass(unittest.TestCase):
    def test_ch_1(self):
        self.assertEqual(ch_1.vowel_extractor("algorithm"), "lgrthm")
        self.assertEqual(ch_1.vowel_extractor("uoiea"), "")
        self.assertEqual(ch_1.vowel_extractor("rhythms"), "rhythms")
        self.assertEqual(ch_1.vowel_extractor("baaabaa"), "bb")
        self.assertEqual(ch_1.vowel_extractor("z"), "z")

    def test_ch_2(self):
        self.assertEqual(ch_2.total_distance("top"), 9)
        self.assertEqual(ch_2.total_distance("reed"), 14)
        self.assertEqual(ch_2.total_distance("zap"), 29)
        self.assertEqual(ch_2.total_distance("qqq"), 0)
        self.assertEqual(ch_2.total_distance("wer"), 3)


if __name__ == "__main__":
    unittest.main()
