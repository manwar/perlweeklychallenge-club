#!/usr/bin/env python3

import unittest
ch_1 = __import__("ch-1")
ch_2 = __import__("ch-2")


class TestClass(unittest.TestCase):
    def test_ch_1(self):
        self.assertEqual(ch_1.fractional_addition_subtraction("1/2+3/2"), "2/1")
        self.assertEqual(ch_1.fractional_addition_subtraction("-5/2-3/2"), "-4/1")
        self.assertEqual(ch_1.fractional_addition_subtraction("5/3-5/3"), "0/1")
        self.assertEqual(ch_1.fractional_addition_subtraction("10/10-1/10+2/5"), "13/10")
        self.assertEqual(ch_1.fractional_addition_subtraction("1/6+1/6+1/6"), "1/2")

    def test_ch_2(self):
        self.assertEqual(ch_2.reconstruct_digits("zroezerotwotwotwo"), "00222")
        self.assertEqual(ch_2.reconstruct_digits("sveeeinght"), "78")
        self.assertEqual(ch_2.reconstruct_digits("onenineninefive"), "1599")
        self.assertEqual(ch_2.reconstruct_digits("zeroonetwothreeeightfivesixsevenninefour"), "0123456789")
        self.assertEqual(ch_2.reconstruct_digits("ninenineninenine"), "9999")


if __name__ == "__main__":
    unittest.main()
