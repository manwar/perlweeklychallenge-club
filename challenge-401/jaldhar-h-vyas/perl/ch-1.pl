#!/usr/bin/perl
use 5.40.1;
use warnings;

sub gcd($a, $b) {
    if ($b == 0) {
        return  $a;
    }

    return gcd($b, $a % $b);
}

my ($expr) = @ARGV;
my $numerator = 0;
my $denominator = 1;

my @terms = $expr =~ / ([+-]? \d+) \/ (\d+) /gx;

for my ($termNumerator, $termDenominator) (@terms) {

    $numerator = $numerator * $termDenominator + $termNumerator * $denominator;
    $denominator = $denominator * $termDenominator;
}

my $commonDivisor = gcd(abs($numerator), abs($denominator)) || 1;

$numerator = int($numerator / $commonDivisor);
$denominator = int($denominator / $commonDivisor);

say "$numerator/$denominator";
