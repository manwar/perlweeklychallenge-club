#!/usr/bin/env perl

use v5.38;
use Test::More;

my @examples = (
    { in => "zzzz",    out => 10 },
    { in => "abcd",    out => 4  },
    { in => "xxyyzz",  out => 9  },
    { in => "bbbabbb", out => 13 },
    { in => "m",       out => 1  },
);

is uniform_substrings($_->{in}), $_->{out} foreach @examples;

done_testing;

sub uniform_substrings($str) {
    my $total = 0;
    while ($str =~ /(.)\1*/g) {
        my $k   = length($&);
        $total += $k * ($k + 1) / 2;
    }
    return $total;
}
