#!/usr/bin/raku

sub MAIN(
    $num
) {
    my $odd = 0;
    my $even = 0;

    for $num.comb.kv -> $index, $digit {
        if $index % 2 == 1 {
            $odd += $digit;
        } else {
            $even += $digit;
        } 
    }

    say $odd == $even;
}
