#!/usr/bin/env perl
use v5.16;
use strict;
use warnings;

=head1 NAME

ch-1.pl - Count letters with odd frequency in the names of decimal digits

=head1 DESCRIPTION

Run without arguments for the tests. Otherwise supply positive integers
in decimal notation. Each line of output is a letter count. For example,
C<204> spells C<twozerofour>, where seven letters have odd counts.

=cut

# Each bit records whether one letter occurs an odd number of times.
# Toggle for every occurrence, including repeated letters within one word.
my @mask = map {
    my $bits = 0;
    $bits ^= 1 << (ord($_) - ord('a')) for split //;
    $bits;
} qw(zero one two three four five six seven eight nine);

sub odd_letters {
    my ($digits) = @_;
    die "Expected a positive integer\n" unless $digits =~ /\A[1-9][0-9]*\z/;

    my $odd = 0;
    $odd ^= $mask[$1] while $digits =~ /([0-9])/g;
    return unpack '%32b*', pack 'V', $odd;    # count the set bits
}

unless (caller) {
    if (@ARGV) {
        say odd_letters($_) for @ARGV;
    } else {
        require Test::More;
        for my $case ([5, 4], [33, 0], [12, 4], [204, 7], [123, 5],
                      [3, 3], [7, 3], ['1234567890' x 100, 0]) {
            my ($digits, $expected) = @$case;
            my $label = length($digits) > 12 ? 'repeated block' : $digits;
            Test::More::is(odd_letters($digits), $expected, "odd letters in $label");
        }
        Test::More::done_testing();
    }
}
1;
