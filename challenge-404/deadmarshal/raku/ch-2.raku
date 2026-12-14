#!/usr/bin/env raku
use Test;
plan 5;

sub total-distance(Str $s --> Int) {
  my $keyboard = 'qwertyuiopasdfghjklzxcvbnm';
  my @idx = 0, |$s.comb.map({$keyboard.index($_) // -1});
  (@idx[1..*] Z- @idx).map(&abs).sum
}

is total-distance('top'),9,'Example 1';
is total-distance('reed'),14,'Example 2';
is total-distance('zap'),29,'Example 3';
is total-distance('qqq'),0,'Example 4';
is total-distance('wer'),3,'Example 5';

