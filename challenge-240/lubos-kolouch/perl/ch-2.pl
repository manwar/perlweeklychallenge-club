#!/usr/bin/env perl
use v5.38;
use warnings;
use Type::Params -sigs;
use Types::Standard qw(ArrayRef Int);
use Test::More;

=head1 NAME

ch-2.pl - Build Array

=head1 SYNOPSIS

    perl ch-2.pl

=head1 DESCRIPTION

Solution for The Weekly Challenge 240, Task 2: Build Array.
Given an array of integers, constructs a new array where each element at
index C<i> is C<$old->[$old->[$i]]>.

=head1 FUNCTIONS

=head2 create_new_array($old)

Takes an array reference of integers C<$old> and returns a new array reference
where C<$new->[$i] = $old->[$old->[$i]]> for each valid index C<$i>.

=cut

signature_for create_new_array => (
    method     => 0,
    positional => [ ArrayRef [Int] ],
);

sub create_new_array ($old) {
    my @new = map { $old->[ $old->[$_] ] } 0 .. $#{$old};

    return \@new;
}

is_deeply( create_new_array( [ 0, 2, 1, 5, 3, 4 ] ), [ 0, 1, 2, 4, 5, 3 ], 'Test Case 1' );
is_deeply( create_new_array( [ 5, 0, 1, 2, 3, 4 ] ), [ 4, 5, 0, 1, 2, 3 ], 'Test Case 2' );

done_testing();
