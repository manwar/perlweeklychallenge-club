#!/usr/bin/env perl
#
#       The Weekly Challenge - Perl & Raku
#       (https://theweeklychallenge.org)
#
#       Challenge 403 Task 1: Odd Letters
#
#       Perl solution by Matthias Muth.
#

use v5.36;

my @digit_odds = (
   # abcdefghijklmnopqrstuvwxyz
   0b00001000000000100100000001, # zero
   0b00001000000001100000000000, # one
   0b00000000000000100001001000, # two
   0b00000001000000000101000000, # three
   0b00000100000000100100100000, # four
   0b00001100100000000000010000, # five
   0b00000000100000000010000100, # six
   0b00000000000001000010010000, # seven
   0b00001011100000000001000000, # eight
   0b00001000100000000000000000, # nine
);

sub odd_letters( $int ) {
    my $word_odds = 0;
    $word_odds ^= $digit_odds[$_]
        for split "", $int;
    return unpack "%32b*", pack "N", $word_odds;    # Number of set bits.
}

use Test2::V0 qw( -no_srand );

my @tests = (
    [ "Example 1", 5, 4 ],
    [ "Example 2", 33, 0 ],
    [ "Example 3", 12, 4 ],
    [ "Example 4", 204, 7 ],
    [ "Example 5", 123, 5 ],
    [ "Own Test 1", "12345678901234567890", 0 ],
);

is odd_letters( $_->[1] ), $_->[2], $_->[0]
    for @tests;

done_testing;
