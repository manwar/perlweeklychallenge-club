#! /usr/bin/perl

use strict;
use warnings;
use experimental 'signatures';

use Test::More tests => 5;

is(substringcounter('zzzz'), 10, 'example 1');
is(substringcounter('abcd'), 4, 'example 2');
is(substringcounter('xxyyxx'), 9, 'example 3');
is(substringcounter('bbbabbb'), 13, 'example 4');
is(substringcounter('m'), 1, 'example 5');

use List::Util qw(all);

sub substringcounter($a0) {
  my $t = 0;
  my @a = split '', $a0;
  my $i = 0;
  while (1) {
    if ($i >= scalar @a) {
      last;
    }
    my $j = scalar @a;
    while ($j > $i) {
      if (all {$_ eq $a[$i]} @a[$i .. $j - 1]) {
        my $tx = $j - $i;
        $t += $tx * ($tx + 1) / 2;
        $i = $j;
        last;
      }
      $j--;
    }
  }
  $t;
}
