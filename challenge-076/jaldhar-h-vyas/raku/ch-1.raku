#!/usr/bin/raku

sub MAIN(
    Int $N,
) {
    my @primeNumbers = (2 .. $N).grep({ .is-prime });

    my @minimumCounts = (0 .. $N).map({ $N + 1 });
    @minimumCounts[0] = 0;

    for @primeNumbers -> $primeNumber {
        for $primeNumber .. $N -> $sum {
            my $candidateCount = @minimumCounts[$sum - $primeNumber] + 1;
            if $candidateCount < @minimumCounts[$sum] {
                @minimumCounts[$sum] = $candidateCount;
            }
        }
    }

    say @minimumCounts[$N] <= $N ?? @minimumCounts[$N] !! 'No prime sum';
}