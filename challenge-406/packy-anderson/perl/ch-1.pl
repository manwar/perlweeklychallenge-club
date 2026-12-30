#!/usr/bin/env perl
use v5.44;

sub abbreviationMagic($str) {
  my $len = length($str) - 2;
  return $str unless $len > 0;
  substr($str, 1,$len) = "$len";
  return $str;
}

sub solution($str) {
  say 'Input: $str = "' . $str . '"';
  say 'Output: "' . abbreviationMagic($str) . '"';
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
