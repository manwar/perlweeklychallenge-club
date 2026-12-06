#!/usr/bin/env perl
use v5.38;
use warnings;
use Type::Params -sigs;
use Types::Standard qw(ArrayRef Int);
use Test::More;

=head1 NAME

ch-1.pl - Running Sum

=head1 SYNOPSIS

    perl ch-1.pl

=head1 DESCRIPTION

Solution for The Weekly Challenge 238, Task 1: Running Sum.
Given an array of integers, returns the running sum where
C<sum[i] = num[0] + num[1] + ... + num[i]>.

=head1 FUNCTIONS

=head2 running_sum($nums)

Returns an arrayref containing the running sum of the integers in C<@{$nums}>.

=cut

signature_for running_sum => (
    method     => 0,
    positional => [ ArrayRef [Int] ],
);

sub running_sum ($nums) {
    my $sum = 0;
    my @result;

    for my $num ( @{$nums} ) {
        $sum += $num;
        push @result, $sum;
    }

    return \@result;
}

is_deeply( running_sum( [ 1, 2, 3, 4, 5 ] ), [ 1, 3, 6, 10, 15 ], 'Test Case 1' );
is_deeply( running_sum( [ 1, 1, 1, 1, 1 ] ), [ 1, 2, 3, 4, 5 ],  'Test Case 2' );
is_deeply( running_sum( [ 0, -1, 1, 2 ] ),   [ 0, -1, 0, 2 ],    'Test Case 3' );

done_testing();
