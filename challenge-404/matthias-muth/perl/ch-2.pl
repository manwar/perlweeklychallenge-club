#!/usr/bin/env perl
#
#       The Weekly Challenge - Perl & Raku
#       (https://theweeklychallenge.org)
#
#       Challenge 404 Task 2: Total Distance
#
#       Perl solution by Matthias Muth.
#

use v5.36;
use feature 'declared_refs';
no warnings 'experimental::declared_refs';

use List::Util qw( sum );
use List::MoreUtils qw( slide );

sub total_distance( $str ) {
    ( my \%pos )->@{ split "", "qwertyuiopasdfghjklzxcvbnm" } = 0..25;
    return sum( slide { abs( $pos{$b} - $pos{$a} ) } "q", split "", $str);
}

use Test2::V0 qw( -no_srand );

my @tests = (
    [ "Example 1", "top", 9 ],
    [ "Example 2", "reed", 14 ],
    [ "Example 3", "zap", 29 ],
    [ "Example 4", "qqq", 0 ],
    [ "Example 5", "wer", 3 ],
);

is total_distance( $_->[1] ), $_->[2], $_->[0]
    for @tests;

done_testing;
