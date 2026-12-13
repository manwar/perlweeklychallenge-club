#! /usr/bin/perl

use strict;
use warnings;
use experimental 'signatures';

use Test::More tests => 5;

is(oddletters(5), 4, 'example 1');
is(oddletters(33), 0, 'example 2');
is(oddletters(12), 4, 'example 3');
is(oddletters(204), 7, 'example 4');
is(oddletters(123), 5, 'example 5');

sub oddletters($a0) {
  my @digits = (
    "zero",
    "one",
    "two",
    "three",
    "four",
    "five",
    "six",
    "seven",
    "eight",
    "nine"
      );
  my %c;
  my $a = $a0;
  while (1) {
    my $d = $a % 10;
    foreach my $ch (split '', $digits[$d]) {
      $c{$ch}++;
    }
    $a = int($a / 10);
    if ($a == 0) {
      last;
    }
  }
    scalar grep {$_ % 2 != 0} values %c;
}
