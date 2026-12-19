#! /usr/bin/raku

use Test;

plan 5;

is(vowelextractor('algorithm'), 'lgrthm', 'example 1');
is(vowelextractor('uoiea'), '', 'example 2');
is(vowelextractor('rhythms'), 'rhythms', 'example 3');
is(vowelextractor('baaabaa'), 'bb', 'example 4');
is(vowelextractor('z'), 'z', 'example 5');

sub vowelextractor($a) {
    my $p = $a;
    $p ~~ s:g/<[aeiou]>+//;
    $p;
}
