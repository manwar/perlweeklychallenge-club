#! /usr/bin/perl

use strict;
use warnings;
use experimental 'signatures';

use Test::More tests => 5;

is(abbreviationmagic('dig'), 'd1g', 'example 1');
is(abbreviationmagic('internationalization'), 'i18n', 'example 2');
is(abbreviationmagic('weekly'), 'w4y', 'example 3');
is(abbreviationmagic('perl'), 'p2l', 'example 4');
is(abbreviationmagic('challenge'), 'c7e', 'example 5');

sub abbreviationmagic($a) {
  if (length($a) <= 2) {
    $a;
  } else {
    my @ac = split '', $a;
    my $b = $ac[0];
    $b .= (length($a) - 2);
    $b .= $ac[-1];
    $b;
  }
}
