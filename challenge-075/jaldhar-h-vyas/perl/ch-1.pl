#!/usr/bin/perl
use 5.40.1;
use warnings;

my $S = shift;
my @C = @ARGV;

my @dp;
for (1 .. $S + 1) {
    push @dp, 0;
}
$dp[0] = 1;

for my $coin (@C) {
    for my $i ($coin .. $S) {
        $dp[$i] += $dp[$i - $coin];
    }
}

say $dp[$S];
