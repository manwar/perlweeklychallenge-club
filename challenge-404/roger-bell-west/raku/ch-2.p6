#! /usr/bin/raku

use Test;

plan 5;

is(totaldistance('top'), 9, 'example 1');
is(totaldistance('reed'), 14, 'example 2');
is(totaldistance('zap'), 29, 'example 3');
is(totaldistance('qqq'), 0, 'example 4');
is(totaldistance('wer'), 3, 'example 5');

sub totaldistance($a) {
    my %kbd;
    for ['q', 'w', 'e', 'r', 't', 'y', 'u', 'i', 'o', 'p',
         'a', 's', 'd', 'f', 'g', 'h', 'j', 'k', 'l',
         'z', 'x', 'c', 'v', 'b', 'n', 'm'].kv -> $i, $c {
        %kbd{$c} = $i;
    }
    my $tot = 0;
    my @cl = $a.comb;
    @cl.unshift('q');
    for @cl.rotor(2 => -1) -> @c {
        $tot += (%kbd{@c[0]} - %kbd{@c[1]}).abs;
    }
    $tot;
}
