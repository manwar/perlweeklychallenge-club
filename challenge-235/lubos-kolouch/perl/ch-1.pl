#!/usr/bin/env perl
use v5.38;
use warnings;
use Type::Params -sigs;
use Types::Standard qw(ArrayRef Int);
use Test::More;

=head1 NAME

ch-1.pl - Remove One

=head1 SYNOPSIS

    perl ch-1.pl

=head1 DESCRIPTION

Solution for The Weekly Challenge 235, Task 1: Remove One.
Given an array of integers, determines whether removing exactly one integer
can make the remaining array strictly increasing.

=head1 FUNCTIONS

=head2 is_increasing($arr)

Returns 1 if the given array reference C<$arr> is strictly increasing, 0 otherwise.

=head2 can_be_made_increasing($ints)

Returns 1 if removing one element from C<$ints> produces a strictly increasing
array, 0 otherwise.

=cut

signature_for is_increasing => (
    method     => 0,
    positional => [ ArrayRef [Int] ],
);

sub is_increasing ($arr) {
    for my $i ( 1 .. $#{$arr} ) {
        return 0 if $arr->[$i] <= $arr->[ $i - 1 ];
    }
    return 1;
}

signature_for can_be_made_increasing => (
    method     => 0,
    positional => [ ArrayRef [Int] ],
);

sub can_be_made_increasing ($ints) {
    for my $i ( 0 .. $#{$ints} ) {
        my @new_list = map { $ints->[$_] } grep { $_ != $i } 0 .. $#{$ints};
        return 1 if is_increasing( \@new_list );
    }
    return 0;
}

is( can_be_made_increasing( [ 0, 2, 9, 4, 6 ] ), 1, 'Example 1' );
is( can_be_made_increasing( [ 5, 1, 3, 2 ] ),    0, 'Example 2' );
is( can_be_made_increasing( [ 2, 2, 3 ] ),       1, 'Example 3' );
done_testing();
