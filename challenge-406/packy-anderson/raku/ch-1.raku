#!/usr/bin/env raku
use v6;

sub abbreviationMagic($str is copy) {
  my $len = $str.chars - 2;
  return $str unless $len > 0;
  $str.substr-rw(1,$len) = "$len";
  return $str;
}

sub solution($str) {
  say 'Input: $str = "' ~ $str ~ '"';
  say 'Output: "' ~ abbreviationMagic($str) ~ '"';
}

say "Example 1";
solution("dig");

say "\nExample 2";
solution("internationalization");

say "\nExample 3";
solution("weekly");

say "\nExample 4";
solution("perl");

say "\nExample 5";
solution("challenge");

say "\nToo Short";
solution("it");