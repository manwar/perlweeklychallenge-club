#!/usr/bin/env raku
use Test;
plan 5;

sub vowel-extractor(Str $s --> Str) {
  $s.subst(/<[aeiou]>/,'',:g);
}

is vowel-extractor('algorithm'),'lgrthm','Example 1';
is vowel-extractor('uoiea'),'','Example 2';
is vowel-extractor('rhythms'),'rhythms','Example 3';
is vowel-extractor('baaabaa'),'bb','Example 4';
is vowel-extractor('z'),'z','Example 5';

