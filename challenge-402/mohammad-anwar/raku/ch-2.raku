#!/usr/bin/env raku

use Test;

my @examples =
    { in => ("hello",  [1,3],[0,3]),        out => "hello"  },
    { in => ("abcd",   [1,6]),              out => "cdab"   },
    { in => ("coding", [0,4],[1,2]),        out => "dingco" },
    { in => ("planet", [0,11],[1,4],[0,2]), out => "netpla" },
    { in => ("z",      [0,5],[1,9]),        out => "z"      },
;

is rotate-string(|$_<in>), $_<out> for @examples;

done-testing;

sub rotate-string(Str $str, **@directions --> Str) {
    my $len = $str.chars;
    return $str if $len == 0;

    my $net-left = 0;
    for @directions -> ($dir, $amt) {
        $net-left += $dir == 0 ?? $amt !! -$amt;
    }

    my $shift = $net-left % $len;
    return $str.substr($shift) ~ $str.substr(0, $shift);
}
