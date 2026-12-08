#!/usr/bin/env perl
use v5.44;

use List::MoreUtils qw( frequency );
use Set::Bag;

my @num_bag = (
  Set::Bag->new(frequency split //, "zero"),
  Set::Bag->new(frequency split //, "one"),
  Set::Bag->new(frequency split //, "two"),
  Set::Bag->new(frequency split //, "three"),
  Set::Bag->new(frequency split //, "four"),
  Set::Bag->new(frequency split //, "five"),
  Set::Bag->new(frequency split //, "six"),
  Set::Bag->new(frequency split //, "seven"),
  Set::Bag->new(frequency split //, "eight"),
  Set::Bag->new(frequency split //, "nine")
);

sub oddLetters($int) {
  my $bag = Set::Bag->new;
  for my $digit (split //, "$int") {
    $bag += $num_bag[$digit];
  }
  scalar(grep { $bag->grab($_) % 2 != 0 } $bag->elements);
}

sub solution($int) {
  say qq/Input: \$int = $int/;
  say 'Output: ' . oddLetters($int);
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