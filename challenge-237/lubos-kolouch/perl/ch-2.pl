#!/usr/bin/env perl
use v5.38;
use warnings;
use Type::Params -sigs;
use Types::Standard qw(ArrayRef Int);
use Test::More;

=head1 NAME

ch-2.pl - Maximise Greatness

=head1 SYNOPSIS

    perl ch-2.pl

=head1 DESCRIPTION

Solution for The Weekly Challenge 237, Task 2: Maximise Greatness.
Given an array of integers, permutes the array to maximize the number of
indices C<$i> where C<< $perm[$i] > $nums[$i] >>.

=head1 FUNCTIONS

=head2 maximise_greatness($nums)

Returns the maximum achievable greatness for the array reference C<$nums>.

=cut

signature_for maximise_greatness => (
    method     => 0,
    positional => [ ArrayRef [Int] ],
);

sub maximise_greatness ($nums) {
    my @sorted = sort { $a <=> $b } @{$nums};
    my $i      = 0;

    for my $val (@sorted) {
        if ( $val > $sorted[$i] ) {
            $i++;
        }
    }

    return $i;
}

is( maximise_greatness( [ 1, 3, 5, 2, 1, 3, 1 ] ), 4, 'Example 1' );
is( maximise_greatness( [ 1, 2, 3, 4 ] ),          3, 'Example 2' );
done_testing();
