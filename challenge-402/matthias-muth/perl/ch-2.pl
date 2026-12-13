#!/usr/bin/env perl
#
#       The Weekly Challenge - Perl & Raku
#       (https://theweeklychallenge.org)
#
#       Challenge 402 Task 2: Circular String Rotations
#
#       Perl solution by Matthias Muth.
#

use v5.36;

sub circular_string_rotations( $str, $directions ) {
    for my ( $dir, $amount ) ( map $_->@*, $directions->@* ) {
        $amount %= length( $str );
        my $length_to_move = $dir ? length( $str ) - $amount : $amount;
        $str .= substr( $str, 0, $length_to_move, "" );
    }
    return $str;
}

use Test2::V0 qw( -no_srand );

my @tests = (
    [ "Example 1", ["hello", [[1, 3], [0, 3]]], "hello" ],
    [ "Example 2", ["abcd", [[1, 6]]], "cdab" ],
    [ "Example 3", ["coding", [[0, 4], [1, 2]]], "dingco" ],
    [ "Example 4", ["xyz", [[0, 2], [0, 2], [1, 1]]], "xyz" ],
    [ "Example 5", ["z", [[0, 5], [1, 9]]], "z" ],
    [ "Own Test 1", ["abcdefg", [[0, 7]]], "abcdefg" ],
    [ "Own Test 2", ["abcdefg", [[1, 7]]], "abcdefg" ],
    [ "Own Test 3", ["abcdefg", [[0, 8]]], "bcdefga" ],
    [ "Own Test 4", ["abcdefg", [[1, 8]]], "gabcdef" ],
);

is circular_string_rotations( $_->[1]->@* ), $_->[2], $_->[0]
    for @tests;

done_testing;
