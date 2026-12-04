#!/usr/bin/env python3
"""Seize The Day - Perl Weekly Challenge 237, Task 1."""

from __future__ import annotations

import datetime
import unittest


def find_day(year: int, month: int, weekday_of_month: int, day_of_week: int) -> int:
    """Find the nth occurrence of a weekday in a given month and year."""
    first_day = datetime.date(year, month, 1)
    days_diff = (day_of_week - first_day.weekday() - 1) % 7
    first_occurrence = first_day + datetime.timedelta(days=days_diff)
    nth_occurrence = first_occurrence + datetime.timedelta(
        days=(weekday_of_month - 1) * 7
    )

    if nth_occurrence.month == month:
        return nth_occurrence.day

    return 0


class TestFindDay(unittest.TestCase):
    """Unit tests for the find_day function."""

    def test_examples(self) -> None:
        """Verify all challenge examples."""
        cases: list[tuple[tuple[int, int, int, int], int]] = [
            ((2024, 4, 3, 2), 16),
            ((2025, 10, 2, 4), 9),
            ((2026, 8, 5, 3), 0),
        ]
        for args, expected in cases:
            with self.subTest(args=args):
                self.assertEqual(find_day(*args), expected)


if __name__ == "__main__":
    unittest.main()
