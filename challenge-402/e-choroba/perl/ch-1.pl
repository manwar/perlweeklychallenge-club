#!/usr/bin/perl
use warnings;
use strict;
use experimental qw( signatures );

sub letters_only_hex($expr) {
    my $hex = sprintf '%X', $expr;
    return "" if $hex =~ tr/2-9//;

    return $hex =~ tr/01/OI/r
}

use Test::More tests => 4;

is letters_only_hex('16'), 'IO', 'Example 1';
is letters_only_hex('10'), 'A', 'Example 2';
is letters_only_hex('2748'), 'ABC', 'Example 3';
is letters_only_hex('4098'), "", 'Example 4';
