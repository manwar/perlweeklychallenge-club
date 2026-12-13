#!/usr/bin/env python3

import unittest
ch_1 = __import__("ch-1")
ch_2 = __import__("ch-2")


class TestClass(unittest.TestCase):
    def test_ch_1(self):
        self.assertEqual(ch_1.odd_letters(5), 4)
        self.assertEqual(ch_1.odd_letters(33), 0)
        self.assertEqual(ch_1.odd_letters(12), 4)
        self.assertEqual(ch_1.odd_letters(204), 7)
        self.assertEqual(ch_1.odd_letters(123), 5)

    def test_ch_2(self):
        self.assertTrue(ch_2.balanced_number("11"))
        self.assertTrue(ch_2.balanced_number("4202"))
        self.assertFalse(ch_2.balanced_number("25"))
        self.assertFalse(ch_2.balanced_number("937186"))
        self.assertTrue(ch_2.balanced_number("998877"))


if __name__ == "__main__":
    unittest.main()
