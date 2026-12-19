#!/usr/bin/env raku
use v6;

sub vowelExtractor($str is copy) {
  S:g/<[aeiou]>// with $str;
}

sub solution($str) {
  say 'Input: $str = "' ~ $str ~ '"';
  say 'Output: "' ~ vowelExtractor($str) ~ '"';
}

say "Example 1";
solution("algorithm");

say "\nExample 2";
solution("uoiea");

say "\nExample 3";
solution("rhythms");

say "\nExample 4";
solution("baaabaa");

say "\nExample 5";
solution("z");
