#! /usr/bin/env raku

unit sub MAIN ($str where $str ~~ /^ <[a..z]> + $/,
               :v(:$verbose));

my $n = $str.chars;

if $n > 2
{
  say ": $str -> { $str.substr(0, 1) } + { $str.substr(1, $n - 2) } + { $str.substr($n - 1) }" if $verbose;
  say $str.substr(0, 1) ~ ($n - 2) ~ $str.substr($n - 1);
}
else
{
  say ": too short, keep as is" if $verbose;
  say $str;
}