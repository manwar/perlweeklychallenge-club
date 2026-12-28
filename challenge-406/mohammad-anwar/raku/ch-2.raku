#!/usr/bin/env raku

use Test;

my @examples =
    { in => "aa",   out => "true"  },
    { in => "az",   out => "false" },
    { in => "fcba", out => "true"  },
    { in => "aaaa", out => "true"  },
    { in => "abed", out => "false" },
;

is can-split-equal-score($_<in>), $_<out> for @examples;

done-testing;

sub can-split-equal-score ($s) {
    my @v = $s.comb.map(*.ord - 96);
    return "false" if @v < 2;

    my $total = 0;
    $total += $_ for @v;

    my $left = 0;
    for ^(@v - 1) -> $i {
        $left += @v[$i];
        return "true" if $left * 2 == $total;
    }
    return "false";
}
