#!/usr/bin/env perl
use v5.16;
use strict;
use warnings;

=head1 NAME

ch-2.pl - Balanced Number, The Weekly Challenge 403

=head1 DESCRIPTION

Pass decimal strings to check whether the digits at even and odd indices
have equal sums. Run without arguments to test the examples.

=cut

sub balanced {
    my ($digits) = @_;
    die "Expected a string of digits\n" unless $digits =~ /\A[0-9]+\z/;

    # Keep the alternating sum with the newest digit positive.
    # Appending a digit reverses every previous sign. Either way,
    # the two index sums are equal exactly when the difference is zero.
    my $difference = 0;
    $difference = $1 - $difference while $digits =~ /([0-9])/g;
    return $difference == 0;
}

unless (caller) {
    if (@ARGV) {
        say balanced($_) ? 'true' : 'false' for @ARGV;
        exit;
    }

    require Test::More;
    for my $case (['11', 1], ['4202', 1], ['25', 0], ['937186', 0],
                  ['998877', 1], ['0011', 1], ['209', 0]) {
        my ($input, $expected) = @$case;
        Test::More::is(0 + balanced($input), $expected, "Balanced $input");
    }
    Test::More::done_testing();
}

1;
