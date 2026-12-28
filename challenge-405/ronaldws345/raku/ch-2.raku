#!/usr/bin/env raku

#`[
    Copied from Mohammed Anwar but I made a change
    that I think makes a contribution.

    uniform-substrings was using a Gauss formula
    to sum from 1 to $k.  Rakudo implements
    the sum on the range object with the Gauss
    formula under the covers and it looks
    clearer to me as a call to the sum method
    on the range. In old Perl add it to
    Math::Utils ?
]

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
#        $total += $k * ($k + 1) / 2;
# see https://github.com/rakudo/rakudo/blob/main/src%2Fcore.c%2FRange.rakumod multi method sum()
        $total += (1 .. $k).sum;
    }
    return $total;
}
