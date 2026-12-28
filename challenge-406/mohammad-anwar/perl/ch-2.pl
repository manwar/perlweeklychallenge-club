#!/usr/bin/env perl

use v5.38;
use Test::More;

my @examples = (
    { in => "aa",   out => "true"  },
    { in => "az",   out => "false" },
    { in => "fcba", out => "true"  },
    { in => "aaaa", out => "true"  },
    { in => "abed", out => "false" },
);

is can_split_equal_score($_->{in}), $_->{out} foreach @examples;

done_testing;

sub can_split_equal_score($s) {
    my @v = map { ord($_) - 96 } split //, $s;
    return "false" if @v < 2;

    my $total = 0;
    $total += $_ for @v;

    my $left = 0;
    for my $i (0 .. $#v - 1) {
        $left += $v[$i];
        return "true" if $left * 2 == $total;
    }
    return "false";
}
