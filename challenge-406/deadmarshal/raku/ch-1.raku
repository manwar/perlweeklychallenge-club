#!/usr/bin/env raku
use Test;
plan 5;

sub abbreviation-magic(Str:D $s){
  my $n = $s.chars;
  return $s if $n < 2;
  $s.substr(0,1) ~ ($n-2) ~ $s.substr(*-1)
}

is abbreviation-magic('dig'),'d1g','Example 1';
is abbreviation-magic('internationalization'),'i18n','Example 2';
is abbreviation-magic('weekly'),'w4y','Example 3';
is abbreviation-magic('perl'),'p2l','Example 4';
is abbreviation-magic('challenge'),'c7e','Example 5';

