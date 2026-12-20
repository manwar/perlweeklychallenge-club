#!/usr/bin/env perl
#
#       The Weekly Challenge - Perl & Raku
#       (https://theweeklychallenge.org)
#
#       Challenge 404 Task 1: Vowel Extractor
#
#       Perl solution by Matthias Muth.
#

use v5.36;

sub vowel_extractor_s( $str ) {
    return $str =~ s/[aeiou]//gr;
}

sub vowel_extractor( $str ) {
    return $str =~ tr/aeiou//dr;
}

use Test2::V0 qw( -no_srand );

my @tests = (
    [ "Example 1", "algorithm", "lgrthm" ],
    [ "Example 2", "uoiea", "" ],
    [ "Example 3", "rhythms", "rhythms" ],
    [ "Example 4", "baaabaa", "bb" ],
    [ "Example 5", "z", "z" ],
);

is vowel_extractor( $_->[1] ), $_->[2], $_->[0]
    for @tests;

done_testing;
