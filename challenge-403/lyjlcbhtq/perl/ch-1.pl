#!/usr/bin/env perl
use v5.16;
use strict;
use warnings;

=head1 NAME

ch-1.pl - Odd Letters, The Weekly Challenge 403

=head1 DESCRIPTION

Pass positive decimal integers to count letters occurring an odd number
of times in the English spellings of their digits. Run without arguments
to test the examples.

=cut

# Bit 0 is 'a', bit 1 is 'b', and so on. Two copies cancel under XOR,
# even within a single digit (both e's in "three" disappear).
my @parity;
for my $word (qw(zero one two three four five six seven eight nine)) {
    my $mask = 0;
    for my $letter (split //, $word) {
        $mask ^= 1 << (ord($letter) - ord('a'));
    }
    push @parity, $mask;
}

sub odd_letters {
    my ($digits) = @_;
    $digits =~ s/\A0+//;    # A positive integer in decimal notation.
    die "Expected a positive integer\n" unless $digits =~ /\A[1-9][0-9]*\z/;

    my $odd = 0;
    $odd ^= $parity[$1] while $digits =~ /([0-9])/g;

    my $count = 0;
    while ($odd) {
        $odd &= $odd - 1;   # Remove the lowest remaining set bit.
        ++$count;
    }
    return $count;
}

unless (caller) {
    if (@ARGV) {
        say odd_letters($_) for @ARGV;
        exit;
    }

    require Test::More;
    for my $case ([5, 4], [33, 0], [12, 4], [204, 7], [123, 5],
                  ['0003', 3], ['9' x 21, 2]) {
        my ($input, $expected) = @$case;
        Test::More::is(odd_letters($input), $expected, "Odd letters in $input");
    }
    Test::More::done_testing();
}

1;
