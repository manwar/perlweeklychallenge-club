#! /usr/bin/env raku

unit sub MAIN (Str $num where $num ~~ /^ <[0..9]> + $/,
               :v(:$verbose));

my @x    = $num.comb.map(*.Int);
my @even = @x[0, 2 ... *];
my @odd  = @x[1, 3 ... *];
my $e    = @even.sum;
my $o    = @odd.sum;

if $verbose
{
  say ": even: { @even.join(" + ") || "0" } = $e";
  say ": odd: { @odd.join(" + ") || "0" } = $o";
}

say $e == $o ?? 'true' !! 'false';