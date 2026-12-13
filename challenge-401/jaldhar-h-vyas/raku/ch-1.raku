#!/usr/bin/raku

sub MAIN(
    $expr
) {
    my $numerator = 0;
    my $denominator = 1;

    my @terms = $expr.match(/ (<[+-]>? \d+) '/' (\d+) /, :g);

    for @terms -> ($termNumerator, $termDenominator) {
        $numerator = $numerator * $termDenominator + $termNumerator * $denominator;
        $denominator = $denominator * $termDenominator;
    }

    my $commonDivisor = ($numerator.abs gcd $denominator.abs) || 1;

    $numerator div= $commonDivisor;
    $denominator div= $commonDivisor;

    say "$numerator/$denominator";
}
