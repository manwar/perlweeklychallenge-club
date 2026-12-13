#! /usr/bin/env raku

unit sub MAIN (Str $expr where $expr ~~ /^ "-"? \d+ \/ \d+ [ <[+-]> \d+ \/ \d+ ] * $/,
               :v(:$verbose));

my @parts = $expr.comb(/ <[+-]>? \d+ \/ \d+ /).map({ my ($n, $d) = .split('/'); $n / $d; });

say ": Fractions: { @parts>>.nude>>.join("/").join(" + ") }" if $verbose;

say @parts.sum.nude.join("/");
