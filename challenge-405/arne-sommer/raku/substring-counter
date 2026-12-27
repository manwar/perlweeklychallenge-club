#! /usr/bin/env raku

unit sub MAIN ($str where $str ~~ /^ <[a..z]> + $/,
               :v(:$verbose));

my $total = 0;

for $str.comb(/ (.) $0 * /) -> $run
{
  my $length = $run.chars;
  my $add    = $length * ($length + 1) / 2;

  $total += $add;

  say ": Partial: $run -> add $add" if $verbose;
}

say $total;