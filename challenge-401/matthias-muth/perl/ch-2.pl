#!/usr/bin/env perl
#
#       The Weekly Challenge - Perl & Raku
#       (https://theweeklychallenge.org)
#
#       Challenge 401 Task 2: Reconstruct Digits
#
#       Perl solution by Matthias Muth.
#

use v5.36;

use List::Util qw( all );
use List::MoreUtils qw( frequency );

sub reconstruct_digits( $str ) {

    state @words = qw( zero one two three four five six seven eight nine );

    # Determine the frequency of all letters in the input string.
    my %n_letters = frequency( split "", $str );

    # Remove number words in an order that ensures that
    # no removal 'steals' letters from possible later number words.
    # See my blog for why this works.
    my @result_digits;
    for ( qw( 0 2 4 6 8 1 3 5 7 9 ) ) {
        # Get the count of letters in this number word.
        my %n_word_letters = frequency split "", $words[$_];

        # Remove this word's letters if all of them are present,
        # and repeat as long as this is possible.
        while ( all { ( $n_letters{$_} // 0 ) >= $n_word_letters{$_} }
            keys %n_word_letters )
        {
            # Subtract the number of occurrences of each letter
            # from the number of letters left in the string.
            $n_letters{$_} -= $n_word_letters{$_}
                for keys %n_word_letters;

            # Add this digit to the result.
            push @result_digits, $_;
        }
    }
    # Return the result digits, sorted, as a string.
    return join "", sort @result_digits;
}

use Test2::V0 qw( -no_srand );

my @tests = (
    [ "Example 1", "zroezerotwotwotwo", "00222" ],
    [ "Example 2", "sveeneinght", "78" ],
    [ "Example 3", "onenineninefive", "1599" ],
    [ "Example 4", "zeroonetwothreeeightfivesixsevenninefour", "0123456789" ],
    [ "Example 5", "ninenineninenine", "9999" ],
);

is reconstruct_digits( $_->[1] ), $_->[2], $_->[0]
    for @tests;

done_testing;
