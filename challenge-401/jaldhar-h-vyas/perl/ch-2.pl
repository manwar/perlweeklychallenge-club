#!/usr/bin/perl
use 5.40.1;
use warnings;

my ($str) = @ARGV;
my %charCounts;

for my $char (split //, $str) {
    $charCounts{$char}++;
}

my @digitWords = (
    ['z', 'zero', 0],
    ['w', 'two', 2],
    ['u', 'four', 4],
    ['x', 'six', 6],
    ['g', 'eight', 8],
    ['o', 'one', 1],
    ['h', 'three', 3],
    ['f', 'five', 5],
    ['s', 'seven', 7],
    ['i', 'nine', 9],
);

my %digitCounts;
for my $word (@digitWords) {
    my ($keyChar, $word, $digit) = @{$word};

    my $count = $charCounts{$keyChar} // 0;
    $digitCounts{$digit} = $count;

    for my $char (split //, $word) {
        $charCounts{$char} -= $count;
    }
}

my $output = q{};
for my $digit (0..9) {
    $output .= $digit x ($digitCounts{$digit} // 0);
}
say $output;
