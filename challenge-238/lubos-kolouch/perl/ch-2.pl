#!/usr/bin/env perl
use v5.38;
use warnings;
use List::Util qw(product);
use Type::Params -sigs;
use Types::Standard qw(ArrayRef Int);
use Test::More;

=head1 NAME

ch-2.pl - Persistence Sort

=head1 SYNOPSIS

    perl ch-2.pl

=head1 DESCRIPTION

Solution for The Weekly Challenge 238, Task 2: Persistence Sort.
Sorts an array of positive integers in increasing order by the number of
multiplicative persistence steps required to reach a single-digit number,
breaking ties by numerical value.

=head1 FUNCTIONS

=head2 persistence_steps($num)

Returns the number of steps required to reduce C<$num> to a single-digit
number by repeatedly multiplying its digits.

=cut

signature_for persistence_steps => (
    method     => 0,
    positional => [Int],
);

sub persistence_steps ($num) {
    my $count = 0;
    while ( $num >= 10 ) {
        $count++;
        $num = product( split //, $num );
    }
    return $count;
}

=head2 persistence_sort($nums)

Returns an arrayref of integers sorted by C<persistence_steps> ascending,
with ties broken by numeric value ascending.

=cut

signature_for persistence_sort => (
    method     => 0,
    positional => [ ArrayRef [Int] ],
);

sub persistence_sort ($nums) {
    my @sorted = sort { persistence_steps($a) <=> persistence_steps($b) || $a <=> $b } @{$nums};
    return \@sorted;
}

is_deeply( persistence_sort( [ 15, 99, 1, 34 ] ), [ 1, 15, 34, 99 ], 'Test Case 1' );
is_deeply( persistence_sort( [ 50, 25, 33, 22 ] ), [ 22, 33, 50, 25 ], 'Test Case 2' );

done_testing();
