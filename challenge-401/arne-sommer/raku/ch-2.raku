#! /usr/bin/env raku

unit sub MAIN (Str $str where $str ~~ /^ <lower> + $/,
               :v(:$verbose));

my %c = $str.comb.Bag;

my @digits;

while %c<z> && %c<e> && %c<r> && %c<o>
{
  %c<z>--; %c<e>--; %c<r>--; %c<o>--;
  @digits.push: 0;
  say ": Extracted zero" if $verbose;
}

while %c<o> && %c<n> && %c<e>
{
  %c<o>--; %c<n>--; %c<e>--;
  @digits.push: 1;
  say ": Extracted one" if $verbose;
}

while %c<t> && %c<w> && %c<o>
{
  %c<t>--; %c<w>--; %c<o>--;
  @digits.push: 2;
  say ": Extracted two" if $verbose;
}

while %c<t> && %c<h> && %c<r> && %c<e> && %c<e> > 1
{
  %c<t>--; %c<h>--; %c<r>--; %c<e>-=2;
  @digits.push: 3;
  say ": Extracted three" if $verbose;
}

while %c<f> && %c<o> && %c<u> && %c<r>
{
  %c<f>--; %c<o>--; %c<u>--; %c<r>--;
  @digits.push: 4;
  say ": Extracted four" if $verbose;
}

while %c<f> && %c<i> && %c<v> && %c<e>
{
  %c<f>--; %c<i>--; %c<v>--; %c<e>--;
  @digits.push: 5;
  say ": Extracted five" if $verbose;
}

while %c<s> && %c<i> && %c<x>
{
  %c<s>--; %c<i>--; %c<x>--;
  @digits.push: 6;
  say ": Extracted six" if $verbose;
}

while %c<s> && %c<e> && %c<e> > 1 && %c<v> && %c<n>
{
  %c<s>--; %c<e>-=2; %c<v>--; %c<n>--;
  @digits.push: 7;
  say ": Extracted seven" if $verbose;
}

while %c<e> && %c<i> && %c<g> && %c<h> && %c<t>
{
  %c<e>--; %c<i>--; %c<g>--; %c<h>--; %c<t>--;
  @digits.push: 8;
  say ": Extracted eight" if $verbose;
}

while %c<n> && %c<n> > 1 && %c<i> && %c<e>
{
  %c<n>-=2; %c<i>--; %c<e>--;
  @digits.push: 9;
  say ": Extracted nine" if $verbose;
}

my $junk = %c.grep({ .value > 0 }).map({ .key x .value }).sort.join;
say ": Junk: $junk" if $verbose && $junk;

say @digits.join;