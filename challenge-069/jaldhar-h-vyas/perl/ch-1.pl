#!/usr/bin/perl
use 5.40.1;
use warnings;

sub isStrobogrammatic($n) {
    my @digits = split //, $n;
    my @strobos = (0, 1, 6, 8, 9);

    for my $digit (@digits) {
        if (!grep { $_ == $digit} @strobos) {
            return false;
        }
    }

    if (scalar @digits > 1 && $digits[0] == 0) {
        return false;
    }

    my $mid = int(scalar @digits / 2);

    if (scalar @digits % 2 == 1 && !grep { $_ == $digits[$mid] } (0, 1, 8)) {
        return false;
    }

    my $left = 0;
    my $right = scalar @digits - 1;

    while ($left < $mid) {
        my $pair = $digits[$left] . $digits[$right];
        if (!grep { $_ eq $pair } qw/00 11 69 88 96/) {
            return false;
        }
        $left++;
        $right--;
    }

    return true;
}

my ($A, $B) = @ARGV;

my @strobogrammaticNumbers;
for my $n ($A .. $B) {
    if (isStrobogrammatic($n)) {
        push @strobogrammaticNumbers, $n;
    }
}

say join q{, }, @strobogrammaticNumbers;
