#!/usr/bin/perl
use 5.40.1;
use warnings;

my ($num) = @ARGV;

my $odd = 0;
my $even = 0;

for my ($index, $digit) (indexed split //, $num) {
    if ($index % 2 == 1) {
        $odd += $digit;
    } else {
        $even += $digit;
    } 
}

say $odd == $even ? 'true': 'false';
