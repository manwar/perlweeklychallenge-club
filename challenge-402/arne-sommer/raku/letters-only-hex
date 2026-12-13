#! /usr/bin/env raku

unit sub MAIN (Str $expr where $expr ~~ /^ <[1..9]> <[0..9]>* $/,
               :v(:$verbose));

my $hex    = $expr.base(16).uc;
my $result = $hex.subst(/0/, 'O', :g).subst(/1/, 'I', :g);
my @bad    = $result.comb.grep: { $_ ~~ /<[2..9]>/ };

if $verbose
{
  say ": $expr => $hex";
  say ": $hex => $result";
  say ": invalid characters: { @bad.join(", ") }" if @bad;
}

say @bad ?? '' !! $result;