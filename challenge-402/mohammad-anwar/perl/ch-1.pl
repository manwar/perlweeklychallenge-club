#!/usr/bin/env perl

use v5.38;
use Test::More;

my @examples = (
    { in => "16",          out => "IO"        },
    { in => "10",          out => "A"         },
    { in => "2748",        out => "ABC"       },
    { in => "4098",        out => ""          },
    { in => "68719476735", out => "FFFFFFFFF" },
);

is letter_only_hex($_->{in}), $_->{out} foreach @examples;

done_testing;

sub letter_only_hex($expr) {
    my $hex = uc sprintf '%x', $expr;
    return "" if $hex =~ /[2-9]/;
    $hex =~ tr/01/OI/;
    return $hex;
}
