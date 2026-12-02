#!/usr/bin/env perl

use v5.38;
use Test::More;

my @examples = (
    { in  => ["hello",  [1,3],[0,3]],        out => "hello"  },
    { in  => ["abcd",   [1,6]],              out => "cdab"   },
    { in  => ["coding", [0,4],[1,2]],        out => "dingco" },
    { in  => ["planet", [0,11],[1,4],[0,2]], out => "netpla" },
    { in  => ["z",      [0,5],[1,9]],        out => "z"      },
);

is rotate_string(@{$_->{in}}), $_->{out} foreach @examples;

done_testing;

sub rotate_string($str, @directions) {
    my $len = length $str;
    return $str if $len == 0;

    my $net_left = 0;
    for my $op (@directions) {
        my ($dir, $amt) = @$op;
        $net_left += ($dir == 0) ? $amt : -$amt;
    }

    my $shift = $net_left % $len;
    return substr($str, $shift) . substr($str, 0, $shift);
}
