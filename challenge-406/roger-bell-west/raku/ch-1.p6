#! /usr/bin/raku

use Test;

plan 5;

is(abbreviationmagic('dig'), 'd1g', 'example 1');
is(abbreviationmagic('internationalization'), 'i18n', 'example 2');
is(abbreviationmagic('weekly'), 'w4y', 'example 3');
is(abbreviationmagic('perl'), 'p2l', 'example 4');
is(abbreviationmagic('challenge'), 'c7e', 'example 5');

sub abbreviationmagic($a) {
  if ($a.chars <= 2) {
    $a;
  } else {
    my @ac = $a.comb;
    my $b = @ac[0];
    $b ~= ($a.chars - 2);
    $b ~= @ac[*-1];
    $b;
  }
}
