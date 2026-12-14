#!/usr/bin/env raku

use Test;

my @examples =
    { in => "top",  out => 9  },
    { in => "reed", out => 14 },
    { in => "",     out => 0  },
    { in => "q",    out => 0  },
    { in => "m",    out => 25 },
;

is typing-distance($_<in>), $_<out> for @examples;

done-testing;

sub typing-distance(Str $str --> Int) {
    my %pos = 'qwertyuiopasdfghjklzxcvbnm'.comb.pairs.invert;
    my ($curr, $dist) = 0, 0;
    for $str.comb -> $ch {
        my $next = %pos{$ch};
        $dist += abs($curr - $next);
        $curr = $next;
    }
    $dist;
}
