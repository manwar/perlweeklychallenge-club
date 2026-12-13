#! /usr/bin/perl

use strict;
use warnings;
use experimental 'signatures';

use Test::More tests => 6;

is(circularstringrotations('hello', [[1, 3], [0, 3]]), 'hello', 'example 1');
is(circularstringrotations('abcd', [[1, 6]]), 'cdab', 'example 2');
is(circularstringrotations('coding', [[0, 4], [1, 2]]), 'dingco', 'example 3');
is(circularstringrotations('planet', [[0, 11], [1, 4], [0, 2]]), 'netpla', 'example 4');
is(circularstringrotations('z', [[0, 5], [1, 9]]), 'z', 'example 5');
is(circularstringrotations('jubilee', [[0, 12], [1, 3], [0, 9]]), 'leejubi', 'example 6');

sub circularstringrotations($st, $dir) {
  my $roll = 0;
  foreach my $v (@{$dir}) {
    if ($v->[0] == 0) {
      $roll += $v->[1];
    } else {
      $roll -= $v->[1];
    }
  }
  $roll %= length($st);
  while ($roll < 0) {
    $roll += length($st);
  }
  my $s1 = $st . $st;
  substr($s1, $roll, length($st));
}
