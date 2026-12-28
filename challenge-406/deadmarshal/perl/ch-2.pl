#!/usr/bin/env perl
use strict;
use warnings;
use Test::More tests => 5;
use List::Util qw(any sum0);

sub equal_score{
  my @scores = map{ord($_) - ord('a') + 1} split '',shift;
  my ($l,$sum) = (0,sum0 @scores);
  pop @scores;
  any {2 * ($l += $_) == $sum} @scores
}

is equal_score('aa'),1,'Example 1';
is equal_score('az'),'','Example 2';
is equal_score('fcba'),1,'Example 3';
is equal_score('aaaa'),1,'Example 4';
is equal_score('abed'),'','Example 5';

