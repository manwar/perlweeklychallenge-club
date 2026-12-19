#!/usr/bin/env raku
use v6;

my $i = 0;
my %index = 'qwertyuiopasdfghjklzxcvbnm'.comb
                                        .map({ $_ => $i++ });

sub totalDistance($str) {
  my ($dist, $last) = (0, 0);
  for $str.comb -> $c {
    $dist += abs($last - %index{$c});
    $last = %index{$c};
  }
  $dist
}

sub solution($str) {
  say 'Input: $str = "' ~ $str ~ '"';
  say 'Output: ' ~ totalDistance($str);
}

say "Example 1";
solution("top");

say "\nExample 2";
solution("reed");

say "\nExample 3";
solution("zap");

say "\nExample 4";
solution("qqq");

say "\nExample 5";
solution("wer");
