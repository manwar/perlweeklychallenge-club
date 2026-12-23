#!/usr/bin/env raku
use v6;

sub substringCounter($str) {
  my @matches = $str ~~ m:g/(.)$0*/;
  my $count = 0;
  for @matches -> $m {
    my $n = $m.Str.chars;
    $count += truncate(($n * ($n+1)) / 2);
  }
  $count
}

sub solution($str) {
  say 'Input: $str = "' ~ $str ~ '"';
  say 'Output: ' ~ substringCounter($str);
}

say "Example 1";
solution("zzzz");

say "\nExample 2";
solution("abcd");

say "\nExample 3";
solution("xxyyxx");

say "\nExample 4";
solution("bbbabbb");

say "\nExample 5";
solution("m");
