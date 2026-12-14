#!/usr/bin/raku

sub MAIN(
    $int
) {
    my %numberWords = (
        0 => 'zero',
        1 => 'one',
        2 => 'two',
        3 => 'three',
        4 => 'four',
        5 => 'five',
        6 => 'six',
        7 => 'seven',
        8 => 'eight',
        9 => 'nine',
    );

    $int
        .comb
        .map({ %numberWords{$_} })
        .join
        .comb
        .classify({ $_}, :into(my %letterCount));

    %letterCount
        .grep({ $_.value.elems % 2 == 1 })
        .elems
        .say;
}
