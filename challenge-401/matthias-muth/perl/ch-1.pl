#!/usr/bin/env perl
#
#       The Weekly Challenge - Perl & Raku
#       (https://theweeklychallenge.org)
#
#       Challenge 401 Task 1: Fractional Addition Substraction
#
#       Perl solution by Matthias Muth.
#

use v5.36;

use Math::BigRat;

sub fractional_addition_substraction_BigRat( $expr ) {
    my $fraction = Math::BigRat->bzero;
    $fraction->badd( $& )
        while $expr =~ m<[+-]?\d+/\d+>g;
    return $fraction->bstr . ( $fraction->is_int ? "/1" : "" );
}

use Math::Prime::Util qw( gcd );

sub fractional_addition_substraction( $expr ) {
    my $fraction = [ 0, 1 ];
    while ( $expr =~ m<([+-]?\d+)/(\d+)>g ) {
        # Add the fraction.
        $fraction = [ $fraction->[0] * $2 + $1 * $fraction->[1],
                      $fraction->[1] * $2 ];
        # Reduce the fraction.
        my $gcd = gcd( $fraction->@* );
        $_ /= $gcd
            for $fraction->@*;
    }
    return "$fraction->[0]/$fraction->[1]";
}

use Test2::V0 qw( -no_srand );

my @tests = (
    [ "Example 1", "1/2+3/2", "2/1" ],
    [ "Example 2", "-5/2-3/2", "-4/1" ],
    [ "Example 3", "5/3-5/3", "0/1" ],
    [ "Example 4", "10/10-1/10+2/5", "13/10" ],
    [ "Example 5", "1/6+1/6+1/6", "1/2" ],
);

is fractional_addition_substraction( $_->[1] ), $_->[2], $_->[0]
    for @tests;

done_testing;
