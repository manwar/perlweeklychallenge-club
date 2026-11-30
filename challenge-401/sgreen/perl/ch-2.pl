#!/usr/bin/env perl

use strict;
use warnings;
use utf8::all;
use feature "say";
use experimental "signatures";

use List::Util 'any';

sub calc_freq ($str) {
    # Calculate the frequency of each letter
    my %freq = ();
    $freq{$_}++ foreach ( split //, $str );
    return %freq;
}

sub main ($str) {
    my @words = (
        # First round
        { word => "eight", unique_letter => "g", number => 8 },
        { word => "four",  unique_letter => "u", number => 4 },
        { word => "two",   unique_letter => "w", number => 2 },
        { word => "six",   unique_letter => "x", number => 6 },
        { word => "zero",  unique_letter => "z", number => 0 },
        # Second round
        { word => "five",  unique_letter => "f", number => 5 },
        { word => "three", unique_letter => "h", number => 3 },
        { word => "seven", unique_letter => "s", number => 7 },
        # Third round
        { word => "nine", unique_letter => "i", number => 9 },
        { word => "one",  unique_letter => "o", number => 1 },
    );

    # Get the frequency of all letters
    my %letter_freq = calc_freq($str);
    my @solution    = ();

    foreach my $wn (@words) {
        my $word          = $wn->{word};
        my $unique_letter = $wn->{unique_letter};
        my $number        = $wn->{number};

        # How many times does the unique letter appear
        my $occurrences = $letter_freq{$unique_letter} // 0;
        if ( $occurrences > 0 ) {
            push @solution, $number x $occurrences;
            # Remove the number of letters
            foreach my $letter ( split //, $word ) {
                $letter_freq{$letter} -= $occurrences;
            }
        }
    }

    # Check we have used all the letters, and not too many
    if ( any { $_ } values(%letter_freq) ) {
        my @mismatch = map { "$_ - $letter_freq{$_}" }
          grep { $letter_freq{$_} != 0 } sort keys(%letter_freq);
        die "Cannot find solution. Mismatched letters: " . join( ", ", @mismatch ) . "\n";
    }

    # Return the string sorted numerically
    say join( "", sort @solution );
}

main(@ARGV);
