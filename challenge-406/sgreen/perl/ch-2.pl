#!/usr/bin/env perl

use strict;
use warnings;
use utf8::all;
use feature "say";
use experimental "signatures";

use List::Util qw(any sum0);

sub main ($str) {
    # Check we only have lower case letters
    if ( $str !~ /^[a-z]+$/ ) {
        die "String must contain lower case letters only\n";
    }

    # Convert the string into a list of integers (a=1, z=26)
    my @numbers = map { ord($_) - ord("a") + 1 } split //, $str;

    # Check whether we can meet the criteria
    my $result = any {
        sum0( @numbers[ 0 .. $_ - 1 ] ) == sum0( @numbers[ $_ .. $#numbers ] )
    } ( 0 .. scalar(@numbers) );
    say $result ? "true" : "false";
}

main(@ARGV);
