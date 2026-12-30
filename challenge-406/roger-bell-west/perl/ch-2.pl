#! /usr/bin/perl

use strict;
use warnings;
use experimental 'signatures';

use Test::More tests => 5;

is(equalscore('aa'), 1, 'example 1');
is(equalscore('az'), 0, 'example 2');
is(equalscore('fcba'), 1, 'example 3');
is(equalscore('aaaa'), 1, 'example 4');
is(equalscore('abed'), 0, 'example 5');

use List::Util qw(sum);

sub equalscore($a0) {
  my $achar = ord('a') - 1;
  my @a = map { ord($_) - $achar } split '',$a0;
  my $t = sum(@a);
  if ($t % 2 != 0) {
    return 0;
  }
  my $t2 = $t / 2;
  my $ta = 0;
  foreach my $c (@a) {
    $ta += $c;
    if ($ta == $t2) {
      return 1;
    }
    if ($ta > $t2) {
      last;
    }
  }
  0;
}
