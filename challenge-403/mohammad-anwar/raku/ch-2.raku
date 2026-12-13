#!/usr/bin/env raku

use Test;

my @examples =
    { in  => "11",     out => "true"  },
    { in  => "4202",   out => "true"  },
    { in  => "25",     out => "false" },
    { in  => "937186", out => "false" },
    { in  => "998877", out => "true"  },
;

is balanced-number($_<in>), $_<out> for @examples;

done-testing;

sub balanced-number($num) {
    my @d = $num.comb;
    my ($even, $odd) = (0, 0);

    for 0 ..^ @d.elems -> $i {
        $i % 2 == 0 ?? ($even += @d[$i]) !! ($odd += @d[$i]);
    }

    return ($even == $odd) ?? "true" !! "false";
}
