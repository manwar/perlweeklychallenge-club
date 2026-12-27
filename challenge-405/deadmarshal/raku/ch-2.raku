#!/usr/bin/env raku
use Test;
plan 5;

sub substring-counter(Str $s --> Int) {
  $s.comb(/(.)$0*/).map({.chars * (.chars+1) div 2}).sum
}

is substring-counter('zzzz'),10,'Example 1';
is substring-counter('abcd'),4,'Example 2';
is substring-counter('xxyyxx'),9,'Example 3';
is substring-counter('bbbabbb'),13,'Example 4';
is substring-counter('m'),1,'Example 5';

