#!/usr/bin/env raku
# :vim ft=raku sw=4 expandtab  # 🦋 ∅∪∩∋∈∉⊆ ≡ ≢ «␤ » ∴
use v6.d;
use Test;

=begin comment
May be edited for no good reason:
404-2: Total Distance       Submitted by: Mohammad Sajid Anwar

You are given a string of lowercase English letters.

Write a script to compute the total distance a single pointer travels from index 0 to type each character sequentially. At each step, the move cost is the absolute difference between the current position and the next character’s position, assuming the keyboard layout 'qwertyuiopasdfghjklzxcvbnm'.
=end comment

my @Test =
    # in        exp
    "top",      9,
    "reed",    14,
    "zap",     29,
    "qqq",      0,
    "wer",      3,
;

my %kb = Map.new: 'qwertyuiopasdfghjklzxcvbnm'.comb.antipairs;


sub task( Str:D() $a is copy = 'reed' --> Int:D) {
    $a = 'q' ~ $a;                                      # XXX magic
    sum do for $a.comb.rotor( 2 => -1) -> @d {
        abs( %kb{@d[0]} - %kb{@d[1]} )
    }

}

for @Test -> $in, $exp {
    is task( $in), $exp, "$exp <- $in";
}

done-testing;

my $str = "abcdefghijklmnopqrstuvwxyz";

say qq{\nInput: \$str = "$str"\nOutput: }, task $str;
