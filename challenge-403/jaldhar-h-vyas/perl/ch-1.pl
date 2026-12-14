#!/usr/bin/perl
use 5.40.1;
use warnings;

my ($int) = @ARGV;

my %numberWords = (
    0 => 'zero',
    1 => 'one',
    2 => 'two',
    3 => 'three',
    4 => 'four',
    5 => 'five',
    6 => 'six',
    7 => 'seven',
    8 => 'eight',
    9 => 'nine',
);

my %letterCount;
for my $char (split //, (join q{}, map { $numberWords{$_} } split //, $int)) {
    $letterCount{$char}++;
}

say scalar grep { $_ % 2 == 1 } values %letterCount;
