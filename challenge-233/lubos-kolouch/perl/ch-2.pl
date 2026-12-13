#!/usr/bin/env perl
use v5.38;
use warnings;
use Type::Params -sigs;
use Types::Standard qw(ArrayRef Int);
use Test::More;

=head1 NAME

ch-2.pl - Frequency Sort

=head1 SYNOPSIS

    perl ch-2.pl

=head1 DESCRIPTION

Solution for The Weekly Challenge 233, Task 2: Frequency Sort.
Sorts the given array of integers in increasing order based on the frequency
of the values. If multiple values have the same frequency, sorts them in
decreasing order.

=head1 FUNCTIONS

=head2 frequency_sort($ints)

Returns an arrayref of integers from C<$ints> sorted by ascending frequency
and descending value on ties.

=cut

signature_for frequency_sort => (
    method     => 0,
    positional => [ ArrayRef [Int] ],
);

sub frequency_sort ($ints) {
    my %frequency;
    $frequency{$_}++ for @{$ints};

    my @sorted = sort { $frequency{$a} <=> $frequency{$b} || $b <=> $a } @{$ints};

    return \@sorted;
}

is_deeply(
    frequency_sort( [ 1, 1, 2, 2, 2, 3 ] ),
    [ 3, 1, 1, 2, 2, 2 ],
    'Example 1',
);
is_deeply(
    frequency_sort( [ 2, 3, 1, 3, 2 ] ),
    [ 1, 3, 3, 2, 2 ],
    'Example 2',
);
is_deeply(
    frequency_sort( [ -1, 1, -6, 4, 5, -6, 1, 4, 1 ] ),
    [ 5, -1, 4, 4, -6, -6, 1, 1, 1 ],
    'Example 3',
);
done_testing();
