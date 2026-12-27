#!/usr/bin/env perl
#
#       The Weekly Challenge - Perl & Raku
#       (https://theweeklychallenge.org)
#
#       Challenge 405 Task 2: Substring Counter
#
#       Perl solution by Matthias Muth.
#

use v5.36;

sub substring_counter( $str ) {
    my $count = 0;
    $count += length( $& ) * ( length( $& ) + 1 ) / 2
        while $str =~ /(.)\g-1*/g;
    return $count;
}

use Test2::V0 qw( -no_srand );

my @tests = (
    [ "Example 1", "zzzz", 10 ],
    [ "Example 2", "abcd", 4 ],
    [ "Example 3", "xxyyxx", 9 ],
    [ "Example 4", "bbbabbb", 13 ],
    [ "Example 5", "m", 1 ],
    [ "Own Test 1",
        join( "", map { $_ x ( ord( $_ ) - ord( 'a' ) + 1 ) } "a".."z" ),
        3276 ],
);

is substring_counter( $_->[1] ), $_->[2], $_->[0]
    for @tests;

done_testing;
