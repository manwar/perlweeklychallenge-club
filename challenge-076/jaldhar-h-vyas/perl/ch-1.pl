#!/usr/bin/perl
use 5.40.1;
use warnings;

sub isPrime($n) {
    if ($n < 2) {
        return false;
    }

    if ($n == 2) {
        return true;
    }

    for my $i (2 .. sqrt($n)) {
        if ($n % $i == 0) {
            return false;
        }
    }

    return true;
}

my ($N) = @ARGV;
my @primeNumbers = grep { isPrime($_) } 2 .. $N;

my @minimumCounts = map { $N + 1 } 0 .. $N;
$minimumCounts[0] = 0;

for my $primeNumber (@primeNumbers) {
    for my $sum ($primeNumber .. $N) {
        my $candidateCount = $minimumCounts[$sum - $primeNumber] + 1;
        if ($candidateCount < $minimumCounts[$sum]) {
            $minimumCounts[$sum] = $candidateCount;
        }
    }
}

say $minimumCounts[$N] <= $N ? $minimumCounts[$N] : 'No prime sum';
