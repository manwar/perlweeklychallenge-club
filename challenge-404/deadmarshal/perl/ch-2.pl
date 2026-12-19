#!/usr/bin/env perl
use strict;
use warnings;
use Test::More tests => 5;

sub total_distance{
  my $keyboard = 'qwertyuiopasdfghjklzxcvbnm';
  my @chars = split '',$_[0];
  my ($prev,$sum) = (0,0);
  foreach(@chars){
    my $idx = index($keyboard,$_);
    $sum += abs($prev - $idx);
    $prev = $idx;
  }
  $sum
}

is total_distance('top'),9,'Example 1';
is total_distance('reed'),14,'Example 2';
is total_distance('zap'),29,'Example 3';
is total_distance('qqq'),0,'Example 4';
is total_distance('wer'),3,'Example 5';

