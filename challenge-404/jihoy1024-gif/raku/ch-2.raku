#!/usr/bin/env raku

# The Weekly Challenge 404, task 2: Total Distance
use v6.d;

my %at = 'qwertyuiopasdfghjklzxcvbnm'.comb.antipairs;

sub distance(Str:D $word --> Int:D) {
    # Prefix the starting position, then pair adjacent keys with one key
    # of overlap. For 'reed' this gives (0,3) (3,2) (2,2) (2,12).
    my @path = 0, |%at{$word.comb};
    @path.rotor(2 => -1).map(-> ($a, $b) { ($b - $a).abs }).sum
}

if @*ARGS {
    .say for @*ARGS.map(&distance);
    exit;
}

use Test;
for top => 9, reed => 14, zap => 29, qqq => 0, wer => 3,
    '' => 0, m => 25, qmqm => 75, abba => 36 -> $case {
    is distance($case.key), $case.value, "type '{$case.key}'";
}
done-testing;
