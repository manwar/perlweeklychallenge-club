#! /usr/bin/raku

use Test;

plan 5;

is(singlecharacterdelta('ab', 'acb'), True, 'example 1');
is(singlecharacterdelta('1203', '1213'), True, 'example 2');
is(singlecharacterdelta('a', ''), True, 'example 3');
is(singlecharacterdelta('cab', 'ad'), False, 'example 4');
is(singlecharacterdelta('abc', 'abc'), False, 'example 5');

sub levenshtein_distance ( Str $s, Str $t --> Int ) {
    my @s = *, |$s.comb;
    my @t = *, |$t.comb;

    my @d;
    @d[$_;  0] = $_ for ^@s.end;
    @d[ 0; $_] = $_ for ^@t.end;

    for 1..@s.end X 1..@t.end -> ($i, $j) {
        @d[$i; $j] = @s[$i] eq @t[$j]
                      ??   @d[$i-1; $j-1]    # No operation required when eq
                      !! ( @d[$i-1; $j  ],   # Deletion
                           @d[$i  ; $j-1],   # Insertion
                           @d[$i-1; $j-1],   # Substitution
                         ).min + 1;
    }

    @d[*-1][*-1];
}

sub singlecharacterdelta( Str $a, Str $b --> Bool) {
    if ($a.chars == 0 && $b.chars == 1) {
        return True;
    }
    if ($a.chars == 1 && $b.chars == 0) {
        return True;
    }
    levenshtein_distance($a, $b) == 1;
}
