#!/usr/bin/env raku
use Test;
plan 5;

sub equal-score(Str:D $s --> Bool){
  my @scores = $s.comb.map(*.ord - ord('a') + 1);
  so @scores.sum == 2 * any([\+] @scores.head(*-1));
}

is-deeply equal-score('aa'),True,'Example 1';
is-deeply equal-score('az'),False,'Example 2';
is-deeply equal-score('fcba'),True,'Example 3';
is-deeply equal-score('aaaa'),True,'Example 4';
is-deeply equal-score('abed'),False,'Example 5';

