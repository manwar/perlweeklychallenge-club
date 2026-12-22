#!/usr/bin/perl
use 5.40.1;
use warnings;

my ($n) = @ARGV;
my $sequence = q{};

for (1 .. $n) {
    my $reversed = reverse $sequence;
    my $switched = $reversed =~ tr/[01]/[10]/r;

    $sequence .= "0$switched";
}

say $sequence;
