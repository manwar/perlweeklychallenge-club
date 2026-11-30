#!/usr/bin/env perl

use strict;
use warnings;
use utf8::all;
use feature "say";
use experimental "signatures";

use Number::Fraction;
use List::Util 'sum';

sub main ($expr) {
    # Extract the fractions from the string
    my @fractions = ( $expr =~ /([+-]?\d+\/-?\d+)/g );

    # Calculate the sum and return the result
    my $total =
      sum( map { Number::Fraction->new($_) } map { s/\+//r } @fractions )
      ->to_string();
    $total .= "/1" if index( $total, "/" ) == -1;
    say $total;
}

main(@ARGV);
