#!/usr/bin/env perl

use strict;
use warnings;
use utf8::all;
use feature "say";
use experimental "signatures";

use List::Util qw(pairs sum);

sub main ( $input_string, @args ) {
    # Turn the inputs to pairs
    my @directions  = pairs(@args);

    # Calculate the final number of moves to the right
    my $final_moves = sum(map { $_->[0] ? 0 - $_->[1] : $_->[1] } @directions);
    $final_moves = $final_moves % length($input_string);

    # Return the shifted string
    say substr( $input_string, $final_moves )
      . substr( $input_string, 0, $final_moves );
}

main(@ARGV);
