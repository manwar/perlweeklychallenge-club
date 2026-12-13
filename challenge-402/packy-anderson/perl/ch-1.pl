#!/usr/bin/env perl
use v5.44;

sub lettersOnlyHex($expr) {
  my $out = (sprintf "%X", $expr) =~ tr/01/OI/r;
  $out =~ /^[ABCDEFIO]+$/ ? $out : "";
}

sub solution($expr) {
  say 'Input: $expr = "' . $expr . '"';
  say 'Output: "' . lettersOnlyHex($expr) . '"';
}

say "Example 1";
solution("16");

say "\nExample 2";
solution("10");

say "\nExample 3";
solution("2748");

say "\nExample 4";
solution("4098");

say "\nExample 5";
solution("68719476735");