#!/usr/bin/raku

sub MAIN(
    *@nums where { @nums.elems >= 4 } #= a list of 4 or more numbers
) {
    my $maxProduct = 0;
    my $maxStart = 0;
    my $maxEnd = 0;

    for 0 .. @nums.end -> $start {
        my $product = 1;

        for $start .. @nums.end -> $end {
            $product *= @nums[$end];
            if $product > $maxProduct {
                $maxProduct = $product;
                $maxStart = $start;
                $maxEnd = $end;
            }
        }
    }

    say q{[}, @nums[$maxStart .. $maxEnd].join(", "), q{]};
}
