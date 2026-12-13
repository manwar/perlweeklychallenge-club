#! /usr/bin/raku

use Test;

plan 5;

is(balancednumber('11'), True, 'example 1');
is(balancednumber('4202'), True, 'example 2');
is(balancednumber('25'), False, 'example 3');
is(balancednumber('937186'), False, 'example 4');
is(balancednumber('998877'), True, 'example 5');

sub balancednumber($a) {
    my $tot = 0;
    for $a.comb -> $d {
        $tot = -$tot + $d;
    }
    $tot == 0;
}
