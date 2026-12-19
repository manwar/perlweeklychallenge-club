#!/usr/bin/env perl
use v5.44;

sub vowelExtractor($str) {
  $str =~ s/[aeiou]//gr;
}

sub solution($str) {
  say 'Input: $str = "' . $str . '"';
  say 'Output: "' . vowelExtractor($str) . '"';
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
