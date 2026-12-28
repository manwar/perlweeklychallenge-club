#!/usr/bin/env python3

import unittest
ch_1 = __import__("ch-1")
ch_2 = __import__("ch-2")


class TestClass(unittest.TestCase):
    def test_ch_1(self):
        self.assertEqual(ch_1.abbreviation_magic("dig"), "d1g")
        self.assertEqual(ch_1.abbreviation_magic("internationalization"), "i18n")
        self.assertEqual(ch_1.abbreviation_magic("weekly"), "w4y")
        self.assertEqual(ch_1.abbreviation_magic("perl"), "p2l")
        self.assertEqual(ch_1.abbreviation_magic("challenge"), "c7e")
        self.assertEqual(ch_1.abbreviation_magic("is"), "is")

    def test_ch_2(self):
        self.assertTrue(ch_2.equal_score("aa"))
        self.assertFalse(ch_2.equal_score("az"))
        self.assertTrue(ch_2.equal_score("fcba"))
        self.assertTrue(ch_2.equal_score("aaaa"))
        self.assertFalse(ch_2.equal_score("abed"))


if __name__ == "__main__":
    unittest.main()
