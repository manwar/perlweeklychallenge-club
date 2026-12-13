#! /usr/bin/env raku

unit sub MAIN (Int $int where $int > 0,
               :v(:$verbose));

my @h = <zero one two three four five six seven eight nine>;

my $word = @h[$int.comb].join;

say ": $word" if $verbose;

my $bag  = $word.comb.Bag;
my @odd  = $bag.grep: { $_.value % 2 == 1 };

if $verbose && @odd
{
  my $odd = @odd.sort(*.key).map({ "{ $_.key } => { $_.value }" }).join(", ");
  say ": $odd";
}

say @odd.elems;