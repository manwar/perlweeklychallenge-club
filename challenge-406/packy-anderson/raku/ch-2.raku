#!/usr/bin/env raku
use v6;

my $base = ord("a") - 1;

sub equalScore($str) {
  my @s = $str.comb.map: *.ord - $base; 
  for 0 .. @s.end - 1 -> $i {
    return 'true' if @s[0..$i].sum == @s[$i+1..*].sum;
  }
  return 'false';
}

sub solution($str) {
  say 'Input: $str = "' ~ $str ~ '"';
  say 'Output: ' ~ equalScore($str);
}

say "Example 1";
solution("bb");

say "\nExample 2";
solution("az");

say "\nExample 3";
solution("fcba");

say "\nExample 4";
solution("aaaa");

say "\nExample 5";
solution("abed");
