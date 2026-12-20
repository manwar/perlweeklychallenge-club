#! /usr/bin/env raku

unit sub MAIN ($str where $str ~~ /^ <[a..z]> + $/,
               :v(:$verbose));

my $kb    = 'qwertyuiopasdfghjklzxcvbnm';
my @pos   = $str.comb.map: { $kb.index($_) };
my $total = 0;
my $cur   = 0;

for @pos -> $p
{
  my $cost = ($p - $cur).abs;
  $total += $cost;

  say ": { $kb.substr($p, 1) } ($p): |$cur - $p| = $cost -> $total" if $verbose;

  $cur = $p;
}

say $total;