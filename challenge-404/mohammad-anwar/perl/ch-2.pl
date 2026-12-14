#!/usr/bin/env perl

use v5.38;
use Test::More;

my @examples = (
    { in => "top",  out => 9  },
    { in => "reed", out => 14 },
    { in => "",     out => 0  },
    { in => "q",    out => 0  },
    { in => "m",    out => 25 },
);

is typing_distance($_->{in}), $_->{out} foreach @examples;

done_testing;

sub typing_distance($str) {
    state $pos = do {
        my $layout = 'qwertyuiopasdfghjklzxcvbnm';
        +{ map { substr($layout, $_, 1) => $_ } 0 .. length($layout) - 1 };
    };

    my ($curr, $dist) = (0, 0);
    for my $ch (split //, $str) {
        my $next = $pos->{$ch};
        $dist += abs($curr - $next);
        $curr = $next;
    }
    return $dist;
}
