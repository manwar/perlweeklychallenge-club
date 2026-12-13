#!/usr/bin/env perl
use v5.16;
use strict;
use warnings;

=head1 NAME

ch-2.pl - Check whether alternate digit sums agree

=head1 DESCRIPTION

Run without arguments for the tests. Otherwise pass one or more nonempty
digit strings. The script prints C<true> or C<false> for each string.
For C<0121> both sums are two, so the result is C<true>.

=cut

sub balanced {
    my ($digits) = @_;
    die "Expected a nonempty string of digits\n" unless $digits =~ /\A[0-9]+\z/;

    # Appending a digit reverses the sign of every previous term.
    # For abc this gives c - (b - a). Only zero matters, so either sign works.
    my $difference = 0;
    $difference = $1 - $difference while $digits =~ /([0-9])/g;
    return $difference == 0 ? 'true' : 'false';
}

unless (caller) {
    if (@ARGV) {
        say balanced($_) for @ARGV;
    } else {
        require Test::More;
        for my $case (['11', 'true'], ['4202', 'true'], ['25', 'false'],
                      ['937186', 'false'], ['998877', 'true'], ['0', 'true'],
                      ['9', 'false'], ['0121', 'true'], ['109', 'false']) {
            Test::More::is(balanced($case->[0]), $case->[1], "balanced $case->[0]");
        }
        Test::More::done_testing();
    }
}
1;
