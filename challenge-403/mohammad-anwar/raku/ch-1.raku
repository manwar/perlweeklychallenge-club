#!/usr/bin/env raku

use Test;

my @examples =
    { in => 5,   out => 4 },
    { in => 33,  out => 0 },
    { in => 12,  out => 4 },
    { in => 204, out => 7 },
    { in => 123, out => 5 },
;

is odd-letter-count($_<in>), $_<out> for @examples;

done-testing;

sub odd-letter-count($int) {
    my @words = <zero one two three four five six seven eight nine>;
    my $text  = ($int.comb.map({ @words[$_] })).join;

    my %freq;
    %freq{$_}++ for $text.comb;

    return +(%freq.values.grep(* % 2 == 1));
}
