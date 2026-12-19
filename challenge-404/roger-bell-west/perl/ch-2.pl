#! /usr/bin/perl

use strict;
use warnings;
use experimental 'signatures';

use Test::More tests => 5;

is(totaldistance('top'), 9, 'example 1');
is(totaldistance('reed'), 14, 'example 2');
is(totaldistance('zap'), 29, 'example 3');
is(totaldistance('qqq'), 0, 'example 4');
is(totaldistance('wer'), 3, 'example 5');

use List::MoreUtils qw(slideatatime);

sub totaldistance($a) {
  my %kbd;
  my @q = ('q', 'w', 'e', 'r', 't', 'y', 'u', 'i', 'o', 'p',
           'a', 's', 'd', 'f', 'g', 'h', 'j', 'k', 'l',
           'z', 'x', 'c', 'v', 'b', 'n', 'm');
  while (my ($i, $c) = each @q) {
    $kbd{$c} = $i;
  }
  my $tot = 0;
  my @cl = split '', $a;
  unshift @cl, 'q';
  my $it = slideatatime(1, 2, @cl);
  my @c;
  while (@c = $it->()) {
    if (scalar @c == 2) {
      $tot += abs($kbd{$c[0]} - $kbd{$c[1]});
    }
  }
  $tot;
}
