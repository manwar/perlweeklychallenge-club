#! /usr/bin/perl

use strict;
use warnings;
use experimental 'signatures';

use Test::More tests => 5;

is(balancednumber('11'), 1, 'example 1');
is(balancednumber('4202'), 1, 'example 2');
is(balancednumber('25'), 0, 'example 3');
is(balancednumber('937186'), 0, 'example 4');
is(balancednumber('998877'), 1, 'example 5');

sub balancednumber($a) {
    my $tot = 0;
    foreach my $d (split '', $a) {
        $tot = -$tot + $d;
    }
    ($tot == 0)?1:0;
}
