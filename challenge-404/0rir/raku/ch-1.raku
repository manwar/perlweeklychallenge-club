#!/usr/bin/env raku
# :vim ft=raku sw=4 expandtab  # 🦋 ∅∪∩∋∈∉⊆ ≡ ≢ «␤ » ∴
use v6.d;
INIT $*RAT-OVERFLOW = FatRat;
use lib $?FILE.IO.cleanup.parent(2).add("lib");
use Test;

=begin comment
May be edited for no good reason:
Task 1: Vowel Extractor
Submitted by: Mohammad Sajid Anwar

You are given a string of lowercase English letters.

Write a script to filter out every vowel (a, e, i, o, u) while preserving the relative order of all remaining characters and return the resulting string, or an empty string if no non-vowel characters remain.
=end comment

my @Test =
    # in                  exp
    "algorithm",        "lgrthm",
    "uoiea",            "",
    "rhythms",          "rhythms",
    "baaabaa",          "bb",
    "z",                "z",
;
plan @Test ÷ 2;

sub task( Str:D() $a is copy -->Str:D) {
    $a ~~ s:g/ <[aeiou]> //;                # XXX magic
    $a;
}

for @Test -> $in, $exp {
    is task( $in), $exp, "$exp <- $in";
}

done-testing;

my $str = "algorithm";

say qq{\nInput: \$str = "$str", Output: "}, task( $str), '"';
