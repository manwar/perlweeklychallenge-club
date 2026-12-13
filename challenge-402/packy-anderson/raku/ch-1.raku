#!/usr/bin/env raku
use v6;

sub lettersOnlyHex($expr) {
  my $out = $expr.Int.base(16).Str.trans('0' => "O", "1" => "I");
  $out ~~ /^<[ABCDEFIO]>+$/ ?? $out !! "";
}

sub solution($expr) {
  say 'Input: $expr = "' ~ $expr ~ '"';
  say 'Output: "' ~ lettersOnlyHex($expr) ~ '"';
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
