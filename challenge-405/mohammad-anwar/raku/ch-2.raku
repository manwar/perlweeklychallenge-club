#!/usr/bin/env raku

use Test;

my @examples = (
    { in => "zzzz",    out => 10 },
    { in => "abcd",    out => 4  },
    { in => "xxyyzz",  out => 9  },
    { in => "bbbabbb", out => 13 },
    { in => "m",       out => 1  },
);

is uniform-substrings($_<in>), $_<out> for @examples;

done-testing;

sub uniform-substrings($str) {
    my $total = 0;
    for $str.match(/(.) $0*/, :g) -> $m {
        my $k   = $m.chars;
        $total += $k * ($k + 1) / 2;
    }
    return $total;
}
