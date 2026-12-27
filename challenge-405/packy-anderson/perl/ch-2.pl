#!/usr/bin/env perl
use v5.44;

sub substringCounter($str) {
  my $count = 0;
  while ( $str =~ /(.)\1*/gp ) {
    my $n = length(${^MATCH});
    $count += int(($n * ($n+1)) / 2);
  }
  $count
}

sub solution($str) {
  say 'Input: $str = "' . $str . '"';
  say 'Output: ' . substringCounter($str);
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
