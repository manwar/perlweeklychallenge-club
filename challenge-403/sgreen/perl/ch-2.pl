#!/usr/bin/env perl

use strict;
use warnings;
use utf8::all;
use feature "say";
use experimental "signatures";

use List::Util qw(pairs sum);

sub main ($num) {
    # Check we have a positive integer.
    if ( $num !~ /^[0-9]+$/ ) {
        die "You must supply a positive integer\n";
    }

    # Add a zero if uneven length
    $num .= "0" if length($num) % 2 == 1;

    my @pairs  = pairs( split //, $num );
    my $result = sum( map { $_->[0] } @pairs ) == sum( map { $_->[1] } @pairs );
    say $result ? 'true' : "false";
}

main(@ARGV);
