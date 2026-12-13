#! /usr/bin/perl

use strict;
use warnings;
use experimental 'signatures';

use Test::More tests => 5;

is(lettersonlyhex('16'), 'IO', 'example 1');
is(lettersonlyhex('10'), 'A', 'example 2');
is(lettersonlyhex('2748'), 'ABC', 'example 3');
is(lettersonlyhex('4098'), '', 'example 4');
is(lettersonlyhex('68719476735'), 'FFFFFFFFF', 'example 5');

sub lettersonlyhex($a0) {
    my $a = 0 + $a0;
    my @v;
    while (1) {
        my $d = $a % 16;
        if ($d >= 10) {
            unshift @v, chr(55 + $d);
        } elsif ($d == 0) {
            unshift @v, "O";
        } elsif ($d == 1) {
            unshift @v, "I";
        } else {
            return "";
        }
        $a = int($a / 16);
        if ($a == 0) {
            last;
        }
    }
    join('', @v);
}
