#!/usr/bin/env raku
use v6;

my @num_bag = [
  "zero".comb.Bag,
  "one".comb.Bag,
  "two".comb.Bag,
  "three".comb.Bag,
  "four".comb.Bag,
  "five".comb.Bag,
  "six".comb.Bag,
  "seven".comb.Bag,
  "eight".comb.Bag,
  "nine".comb.Bag
];

sub oddLetters($int) {
  my $bag = BagHash.new;
  for $int.Str.comb -> $digit {
    $bag (+)= @num_bag[$digit];
  }
  $bag.pairs.grep({ $_.value % 2 != 0 }).elems;
}

sub solution($int) {
  say qq/Input: \$int = $int/;
  say 'Output: ' ~ oddLetters($int);
}

say "Example 1";
solution(5);

say "\nExample 2";
solution(33);

say "\nExample 3";
solution(12);

say "\nExample 4";
solution(204);

say "\nExample 5";
solution(123);
