#!/usr/bin/raku

sub isStrobogrammatic($n) {
    my @digits = $n.comb».Int;
    my @strobos = (0, 1, 6, 8, 9);

    if @digits ∖ @strobos {
        return False;
    }

    if @digits.elems > 1 && @digits[0] == 0 {
        return False;
    }

    my $mid = @digits.elems div 2;

    if @digits.elems % 2 == 1 && @digits[$mid]  ∉ (0, 1, 8) {
        return False;
    }

    my $left = 0;
    my $right = @digits.end;

    while $left < $mid {
        if (@digits[$left] ~ @digits[$right]) ∉ qw/00 11 69 88 96/ {
            return False;
        }
        $left++;
        $right--;
    }

    return True;
}

sub MAIN(
    $A,
    $B
) {
    my @strobogrammaticNumbers;
    for $A .. $B -> $n {
        if isStrobogrammatic($n) {
            @strobogrammaticNumbers.push($n);
        }
    }

    @strobogrammaticNumbers.join(q{, }).say;
}
