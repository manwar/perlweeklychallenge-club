#!/usr/bin/env perl
use strict;
use warnings;
use Math::BigInt;

sub rotate_string {
    my ($word, @moves) = @_;
    my $length = length $word;
    return $word unless $length;
    my $cut = 0;
    for my $move (@moves) {
        my ($right, $amount) = @$move;
        my $step = Math::BigInt->new($amount)->bmod($length)->numify();
        $cut = ($cut + ($right ? -$step : $step)) % $length;
    }
    return substr($word, $cut) . substr($word, 0, $cut);
}

unless (caller) {
    die "Usage: perl ch-2.pl WORD [0:AMOUNT|1:AMOUNT ...]\n" unless @ARGV;
    my $word = shift @ARGV;
    my @moves = map {
        /\A([01]):([0-9]+)\z/ or die "Invalid move: $_\n";
        [$1, $2];
    } @ARGV;
    print rotate_string($word, @moves), "\n";
}
1;
