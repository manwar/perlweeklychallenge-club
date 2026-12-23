#!/usr/bin/raku

sub MAIN(
    Int $S, #= sum
    *@C #= set of coins
) {
    my @dp = 0 xx $S + 1;
    @dp[0] = 1;

    for @C -> $coin {
        for $coin .. $S -> $i {
            @dp[$i] += @dp[$i - $coin];
        }
    }

    say @dp[$S];
}