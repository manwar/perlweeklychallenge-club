#!/usr/bin/env perl
use v5.38;
use warnings;
use Type::Params -sigs;
use Types::Standard qw(ArrayRef Int);
use Test::More;

=head1 NAME

ch-1.pl - Arithmetic Triplets

=head1 SYNOPSIS

    perl ch-1.pl

=head1 DESCRIPTION

Solution for The Weekly Challenge 241, Task 1: Arithmetic Triplets.
Counts the number of unique arithmetic triplets in a strictly increasing
integer array with a given common difference C<$diff>.

=head1 FUNCTIONS

=head2 count_arithmetic_triplets($nums, $diff)

Returns the count of unique arithmetic triplets in arrayref C<$nums>
with difference C<$diff>.

=cut

signature_for count_arithmetic_triplets => (
    method     => 0,
    positional => [ ArrayRef [Int], Int ],
);

sub count_arithmetic_triplets ( $nums, $diff ) {
    my $count    = 0;
    my %nums_set = map { $_ => 1 } @{$nums};

    for my $num ( @{$nums} ) {
        if ( exists $nums_set{ $num + $diff } && exists $nums_set{ $num - $diff } ) {
            $count++;
        }
    }

    return $count;
}

is( count_arithmetic_triplets( [ 0, 1, 4, 6, 7, 10 ], 3 ), 2, 'Example 1' );
is( count_arithmetic_triplets( [ 4, 5, 6, 7, 8, 9 ],  2 ), 2, 'Example 2' );
done_testing();
