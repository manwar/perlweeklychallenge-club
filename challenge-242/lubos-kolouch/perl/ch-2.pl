#!/usr/bin/env perl
use v5.38;
use warnings;
use Type::Params -sigs;
use Types::Standard qw(ArrayRef Int);
use Test::More;

=head1 NAME

ch-2.pl - Flip Matrix

=head1 SYNOPSIS

    perl ch-2.pl

=head1 DESCRIPTION

Solution for The Weekly Challenge 242, Task 2: Flip Matrix.
Given an C<n x n> binary matrix, reverses each row horizontally and inverts
every binary value (C<0> becomes C<1>, C<1> becomes C<0>).

=head1 FUNCTIONS

=head2 flip_matrix($matrix)

Takes an array reference of array references of integers C<$matrix> and returns
a new flipped matrix as an array reference of array references.

=cut

signature_for flip_matrix => (
    method     => 0,
    positional => [ ArrayRef [ ArrayRef [Int] ] ],
);

sub flip_matrix ($matrix) {
    return [ map { [ map { 1 - $_ } reverse @{$_} ] } @{$matrix} ];
}

is_deeply(
    flip_matrix( [ [ 1, 1, 0 ], [ 1, 0, 1 ], [ 0, 0, 0 ] ] ),
    [ [ 1, 0, 0 ], [ 0, 1, 0 ], [ 1, 1, 1 ] ],
    'Example 1'
);

is_deeply(
    flip_matrix(
        [ [ 1, 1, 0, 0 ], [ 1, 0, 0, 1 ], [ 0, 1, 1, 1 ], [ 1, 0, 1, 0 ] ]
    ),
    [ [ 1, 1, 0, 0 ], [ 0, 1, 1, 0 ], [ 0, 0, 0, 1 ], [ 1, 0, 1, 0 ] ],
    'Example 2'
);

done_testing();
