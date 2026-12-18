#!/usr/bin/env raku

# The Weekly Challenge 404, task 1: Vowel Extractor
use v6.d;

sub without-vowels(Str:D $word --> Str:D) {
    # Keep each non-vowel in the order encountered.
    $word.comb(/<-[aeiou]>/).join
}

if @*ARGS {
    .say for @*ARGS.map(&without-vowels);
    exit;
}

use Test;
for algorithm => 'lgrthm', uoiea => '', rhythms => 'rhythms',
    baaabaa => 'bb', z => 'z', '' => '', queue => 'q', abecidofu => 'bcdf' -> $case {
    is without-vowels($case.key), $case.value, "filter '{$case.key}'";
}
done-testing;
