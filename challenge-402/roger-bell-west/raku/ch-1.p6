#! /usr/bin/raku

use Test;

plan 5;

is(lettersonlyhex('16'), 'IO', 'example 1');
is(lettersonlyhex('10'), 'A', 'example 2');
is(lettersonlyhex('2748'), 'ABC', 'example 3');
is(lettersonlyhex('4098'), '', 'example 4');
is(lettersonlyhex('68719476735'), 'FFFFFFFFF', 'example 5');

sub lettersonlyhex($a0) {
    my $a = 0 + $a0;
    my @v;
    loop {
        my $d = $a % 16;
        if ($d >= 10) {
            @v.unshift(chr(55 + $d));
        } elsif ($d == 0) {
            @v.unshift("O");
        } elsif ($d == 1) {
            @v.unshift("I");
        } else {
            return "";
        }
        $a div= 16;
        if ($a == 0) {
            last;
        }
    }
    @v.join('');
}
