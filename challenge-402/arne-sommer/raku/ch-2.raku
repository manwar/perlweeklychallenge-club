#! /usr/bin/env raku

unit sub MAIN (Str $str is copy where $str ~~ /^ <[a..z]>+ $/,
               *@rest where @rest.elems >= 2 && @rest.elems % 2 == 0
                         && all(@rest) ~~ Int
                         && all(@rest.batch(2)».[0]) ~~ 0 | 1
                         && all(@rest.batch(2)».[1]) >= 0,
               :v(:$verbose));

for @rest -> $d, $a
{
  my $n    = $str.chars;
  my $left = $d ?? ($n - $a mod $n) mod $n !! $a mod $n;
  my $next = $str.substr($left) ~ $str.substr(0, $left);
  say ": [$d, $a] " ~ ($d ?? "right" !! "left") ~ " $a: \"$str\" => \"$next\""
    if $verbose;
  $str = $next;
}

say $str;