#!/usr/bin/env perl
use v5.38;
use warnings;
use Type::Params -sigs;
use Types::Standard qw(ArrayRef Int);
use Test::More;

=head1 NAME

ch-2.pl - Unequal Triplets

=head1 SYNOPSIS

    perl ch-2.pl

=head1 DESCRIPTION

Solution for The Weekly Challenge 234, Task 2: Unequal Triplets.
Given an array of positive integers, counts the number of triplets
(i, j, k) such that nums[i], nums[j], and nums[k] are pairwise distinct.

=head1 FUNCTIONS

=head2 unequal_triplets($ints)

Returns the number of pairwise unequal triplets in the array reference C<$ints>.

=cut

signature_for unequal_triplets => (
    method     => 0,
    positional => [ ArrayRef [Int] ],
);

sub unequal_triplets ($ints) {
    my %freq;
    $freq{$_}++ for @{$ints};

    my $count          = 0;
    my @unique_numbers = keys %freq;

    for my $i ( 0 .. $#unique_numbers ) {
        for my $j ( $i + 1 .. $#unique_numbers ) {
            for my $k ( $j + 1 .. $#unique_numbers ) {
                $count +=
                  $freq{ $unique_numbers[$i] } *
                  $freq{ $unique_numbers[$j] } *
                  $freq{ $unique_numbers[$k] };
            }
        }
    }

    return $count;
}

is( unequal_triplets( [ 4, 4, 2, 4, 3 ] ),          3,  'Example 1' );
is( unequal_triplets( [ 1, 1, 1, 1, 1 ] ),          0,  'Example 2' );
is( unequal_triplets( [ 4, 7, 1, 10, 7, 4, 1, 1 ] ), 28, 'Example 3' );
done_testing();
