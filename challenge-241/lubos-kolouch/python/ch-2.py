#!/usr/bin/env python3
"""Prime Order - Perl Weekly Challenge 241, Task 2."""

from __future__ import annotations

import math
import unittest


def prime_factors(n: int) -> list[int]:
    """Return the list of prime factors of n (with multiplicity)."""
    factors: list[int] = []
    while n % 2 == 0:
        factors.append(2)
        n //= 2
    for i in range(3, math.isqrt(n) + 1, 2):
        while n % i == 0:
            factors.append(i)
            n //= i
    if n > 2:
        factors.append(n)
    return factors


def sort_by_prime_factors(nums: list[int]) -> list[int]:
    """Sort nums by ascending count of prime factors, tie-breaking by value."""
    nums_with_factors: list[tuple[int, int]] = [
        (len(prime_factors(num)), num) for num in nums
    ]
    nums_with_factors.sort()
    return [num for _, num in nums_with_factors]


class TestPrimeOrder(unittest.TestCase):
    """Unit tests for the sort_by_prime_factors function."""

    def test_examples(self) -> None:
        """Verify all challenge examples."""
        cases: list[tuple[list[int], list[int]]] = [
            ([11, 8, 27, 4], [11, 4, 8, 27]),
        ]
        for nums, expected in cases:
            with self.subTest(nums=nums):
                self.assertEqual(sort_by_prime_factors(nums), expected)


if __name__ == "__main__":
    unittest.main()
