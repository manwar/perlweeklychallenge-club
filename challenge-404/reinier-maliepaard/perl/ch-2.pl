#!/usr/bin/perl
use strict;
use warnings;

my $keyboard = "qwertyuiopasdfghjklzxcvbnm";

my %index;
my @chars = split //, $keyboard;

@index{@chars} = (0 .. $#chars);

sub distance {
    my ($word) = @_;

    my @letters = split //, $word;
    my $total = 0;
    my $previous = 0;

    for my $letter (@letters) {
        my $current = $index{$letter};
        $total += abs($previous - $current);
        $previous = $current;
    }

    return $total;
}

# Testcases

for my $word (qw(top reed zap qqq wer)) {
    print "$word: ", distance($word), "\n";
}

# Output testcases:
# top: 9
# reed: 14
# zap: 29
# qqq: 0
# wer: 3
