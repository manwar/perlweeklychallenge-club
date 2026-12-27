#! /usr/bin/perl

use strict;
use warnings;
use experimental 'signatures';

use Test::More tests => 5;

is(singlecharacterdelta('ab', 'acb'), 1, 'example 1');
is(singlecharacterdelta('1203', '1213'), 1, 'example 2');
is(singlecharacterdelta('a', ''), 1, 'example 3');
is(singlecharacterdelta('cab', 'ad'), 0, 'example 4');
is(singlecharacterdelta('abc', 'abc'), 0, 'example 5');

use List::Util qw(min);

sub levenshtein_distance {
  my ($s, $t) = @_;

  return length($t) if $s eq '';
  return length($s) if $t eq '';

  do {
    my ($s1, $t1) = (substr($s, 1), substr($t, 1));

    (substr($s, 0, 1) eq substr($t, 0, 1))
      ? levenshtein_distance($s1, $t1)
      : 1 + min(
        levenshtein_distance($s1, $t1),
        levenshtein_distance($s,  $t1),
        levenshtein_distance($s1, $t ),
          );
  };
}

sub singlecharacterdelta($a, $b) {
  (levenshtein_distance($a, $b) == 1)?1:0;
}
