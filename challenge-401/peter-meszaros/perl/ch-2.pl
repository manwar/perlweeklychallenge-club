#!/usr/bin/env perl
#
=head1 Task 2: Reconstruct Digits

Submitted by: Mohammad Sajid Anwar

You are given a string containing an out-of-order English representation of
digits 0-9.  Write a script to return the digits in ascending order.

=head2 Example 1

    Input: $str = "zroezerotwotwotwo"
    Output: "00222"

    'z' appears two times => two "zero"
    'w' appears three times => three "two"

=head2 Example 2

    Input: $str = "sveeeinght"
    Output: "78"

    'g' appears one time => one "eight"
    Removing the letters of "eight" leaves "sveen".
    Now 'v' appears one time => one "seven"

=head2 Example 3

    Input: $str = "onenineninefive"
    Output: "1599"

    'f' appears one time => one "five"
    After removing "five", 'o' appears one time => one "one".
    The remaining letters are "ninenine", where 'i' appears two times => two "nine".

=head2 Example 4

    Input: $str = "zeroonetwothreeeightfivesixsevenninefour"
    Output: "0123456789"

    The input contains the scrambled letters of every single digit from 0 through 9 exactly once:
    "zero", "one", "two", "three", "four", "five", "six", "seven", "eight", "nine".

=head2 Example 5

    Input: $str = "ninenineninenine"
    Output: "9999"

    Character counts: 'n' = 8, 'i' = 4, 'e' = 4.
    Every set of letters matches "nine", giving four 9s.

=cut

use strict;
use warnings;
use v5.44.0;
use Test2::V0 -no_srand => 1;
use Data::Dumper;
use constant { true => 1, false => 0 };

my @cases = (
    {str => "zroezerotwotwotwo",                        out => "00222",      name => 'Example 1'},
    {str => "sveeeinght",                               out => "78",         name => 'Example 2'},
    {str => "onenineninefive",                          out => "1599",       name => 'Example 3'},
    {str => "zeroonetwothreeeightfivesixsevenninefour", out => "0123456789", name => 'Example 4'},
    {str => "ninenineninenine",                         out => "9999",       name => 'Example 5'},
);

sub reconstruct_digits
{
    my $str = shift;

    my @digits = (
        [0, 'z'],
        [2, 'w'],
        [4, 'u'],
        [6, 'x'],
        [8, 'g'],
        [3, 'h'],
        [5, 'f'],
        [7, 's'],
        [9, 'i'],
        [1, 'o'],
    );

    my @words = qw(zero one two three four five six seven eight nine);
    my @result;

    my %count;
    $count{$_}++ for split //, $str;

    for my $entry (@digits) {
        my ($digit, $key) = $entry->@*;
        my $n = $count{$key} // 0;

        $result[$digit] = $n;

        $count{$_} -= $n for (split //, $words[$digit]);
    }

    return join '', map { $_ x ($result[$_] // 0) } 0 .. 9;
}

for my $case (@cases) {
    my $got = reconstruct_digits($case->{str});
    is($got, $case->{out}, $case->{name});
}
done_testing();

exit 0;
