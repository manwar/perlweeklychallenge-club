#!/usr/bin/env perl
#
#       The Weekly Challenge - Perl & Raku
#       (https://theweeklychallenge.org)
#
#       Challenge 405 Task 1: Single Character Delta
#
#       Perl solution by Matthias Muth.
#

use v5.36;

sub single_character_delta( $source, $target ) {
    # Check for addition or deletion of exactly one character.
    # The lengths of source and target string must differ by 1.
    # An added character can be anywhere before, between or after
    # the existing characters. Example: /^.?a.?b.?c.?d.?$/.
    # A deleted character must be one of the existing characters
    # missing in the target string. Example: /^a?b?c?d?$/.
    if ( abs( length( $source ) - length( $target ) ) == 1 ) {
        my $re =
            length( $source ) < length( $target )
            ? ( ".?" . ( join ".?", split //, $source ) . ".?" )
            : join "", map "$_?", split //, $source;
        return $target =~ /^$re$/;
    }

    # Check for a change of exactly one character.
    # Source and target string must have the same length.
    # After a string XOR of source and target, the count of non-zero
    # characters has to be exactly 1.
    return length( $source ) == length( $target )
        && length( ( $source ^. $target ) =~ tr/\0//dr ) == 1;
}

use Test2::V0 qw( -no_srand );

my @tests = (
    [ "Example 1", ["ab", "acb"], T ],
    [ "Example 2", ["1203", 1213], T ],
    [ "Example 3", ["a", ""], T ],
    [ "Example 4", ["cab", "ad"], F ],
    [ "Example 5", ["abc", "abc"], F ],
    [ "Own Test 1", ["abcdef", "axcdef"], T ],
    [ "Own Test 2", ["abcdef", "axcdey"], F ],
    [ "Own Test 3", ["", "a"], T ],
);

is single_character_delta( $_->[1]->@* ), $_->[2], $_->[0]
    for @tests;

done_testing;
