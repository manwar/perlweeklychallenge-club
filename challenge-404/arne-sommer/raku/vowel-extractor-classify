#! /usr/bin/env raku

unit sub MAIN (Str $str where $str ~~ /^ <[a..z]> + $/,
               :v(:$verbose));

my %out = $str.comb.classify: { /<[aeiou]>/ ?? "-" !! "+" };

say ": removed: { %out<->.join || "none" }" if $verbose;

say %out<+>.join;