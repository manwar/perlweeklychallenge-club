#!/usr/bin/env perl
#
#       The Weekly Challenge - Perl & Raku
#       (https://theweeklychallenge.org)
#
#       Challenge 403 Task 2: Balanced Number
#
#       Perl solution by Matthias Muth.
#

use v5.40;
use builtin qw( indexed );

sub balanced_number( $num ) {
    my $balance = 0;
    for my ( $index, $digit ) ( indexed split "", $num ) {
        $balance += $index % 2 == 0 ? $digit : -$digit;
    }
    return $balance == 0;
}

use Test2::V0 qw( -no_srand );

my @tests = (
    [ "Example 1", "11", T ],
    [ "Example 2", "4202", T ],
    [ "Example 3", "25", F ],
    [ "Example 4", "937186", F ],
    [ "Example 5", "998877", T ],
);

is balanced_number( $_->[1] ), $_->[2], $_->[0]
    for @tests;

done_testing;
