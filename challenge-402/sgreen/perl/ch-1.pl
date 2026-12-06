#!/usr/bin/env perl

use strict;
use warnings;
use utf8::all;
use feature "say";
use experimental "signatures";

sub main ($expr) {
    # Convert the number to hex, stripping the leading "0x"
    my $hex_string = sprintf '%x', $expr;

    if ( $hex_string !~ /^[01a-f]+$/ ) {
        # The hex string contains characters that cannot be matched
        say '""';
    }
    else {
        # Convert to upper case, and convert the 0 and 1 to O and I
        $hex_string =~ tr/01/OI/;
        say '"' . uc($hex_string) . '"';
    }
}

main(@ARGV);
