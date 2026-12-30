#!/usr/bin/env perl
use v5.44;

use List::AllUtils qw( sum );
my $base = ord("a") - 1;

sub equalScore($str) {
  my @s = map { ord($_) - $base } split //, $str; 
  for my $i ( 0 .. $#s - 1 ) {
    return 'true' if sum(@s[0..$i]) == sum(@s[$i+1..$#s]);
  }
  return 'false';
}

sub solution($str) {
  say 'Input: $str = "' . $str . '"';
  say 'Output: ' . equalScore($str);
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
