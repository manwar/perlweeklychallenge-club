#!/usr/bin/env raku
use v6;

use Algorithm::Diff;

sub singleCharacterDelta($source, $target) {
  return "false" if $source eq $target; # trivial case
  my $len = LCS_length($source.comb, $target.comb);
  my $maxlen = ($source.chars, $target.chars).max;
  $len + 1 == $maxlen ?? "true" !! "false";
}

sub solution($source, $target) {
  say 'Input: $source = "' ~ $source ~ '"';
  say '       $target = "' ~ $target ~ '"';
  say 'Output: ' ~ singleCharacterDelta($source, $target);
}

say "Example 1";
solution("ab", "acb");

say "\nExample 2";
solution("1203", "1213");

say "\nExample 3";
solution("a", "");

say "\nExample 4";
solution("cab", "ad");

say "\nExample 5";
solution("abc", "abc");

say "\nExample 6";
solution("abc", "cbad");

say "\nExample 7";
solution("1203", "112034");