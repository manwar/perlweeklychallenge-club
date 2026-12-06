#!/usr/bin/perl
use 5.40.1;
use warnings;

sub rotate($array, $amount) {
    for my $i (1 .. abs($amount)) {
        if ($amount < 0) {
            unshift @{$array}, pop @{$array};
        } else {
            push @{$array}, shift @{$array};
        }
    }

    return wantarray ? @{$array} : $array;
}

my $str = shift;
my @directions = @ARGV;

my @chars = split //, $str;
for my ($direction, $amount) (map { (split /\s+/, $_) } @directions) {
    @chars = rotate(\@chars, ($direction == 1 ? -$amount : $amount));
}
say join q{}, @chars;
