#!/usr/bin/env perl

use v5.38;
use Test::More;

my @examples = (
    { in  => "11",     out => "true"  },
    { in  => "4202",   out => "true"  },
    { in  => "25",     out => "false" },
    { in  => "937186", out => "false" },
    { in  => "998877", out => "true"  },
);

is balanced_number($_->{in}), $_->{out} foreach @examples;

done_testing;

sub balanced_number($num) {
    my @d = split //, $num;
    my ($even, $odd) = (0, 0);

    for my $i (0 .. $#d) {
        $i % 2 == 0 ? ($even += $d[$i]) : ($odd += $d[$i]);
    }

    return ($even == $odd)?("true"):("false");
}
