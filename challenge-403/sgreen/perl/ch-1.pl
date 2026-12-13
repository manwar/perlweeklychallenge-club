#!/usr/bin/env perl

use strict;
use warnings;
use utf8::all;
use feature "say";
use experimental "signatures";

sub calc_freq ($str) {
    # Calculate the frequency of each letter
    my %freq = ();
    $freq{$_}++ foreach ( split //, $str );
    return %freq;
}

sub main ($int) {
    # A list of numbers as words
    my @words = (
        "zero", "one",   "two",   "three", "four", "five",
        "six",  "seven", "eight", "nine",
    );

    # Check we have a positive integer.
    if ( $int !~ /^[0-9]+$/ ) {
        die "You must supply a positive integer\n";
    }

    # Convert the digits into one long word, and calculate the frequency of
    #  each letter
    my $number_as_word = join( "", map { $words[$_] } split( //, $int ) );
    my %freq           = calc_freq($number_as_word);

    # Count the odd occurrences.
    my $result = grep { $_ % 2 } values(%freq);
    say $result;
}

main(@ARGV);
