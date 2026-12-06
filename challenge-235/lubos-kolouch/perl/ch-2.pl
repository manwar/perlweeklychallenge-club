#!/usr/bin/env perl
use v5.38;
use warnings;
use Type::Params -sigs;
use Types::Standard qw(ArrayRef Int);
use Test::More;

=head1 NAME

ch-2.pl - Duplicate Zeros

=head1 SYNOPSIS

    perl ch-2.pl

=head1 DESCRIPTION

Solution for The Weekly Challenge 235, Task 2: Duplicate Zeros.
Duplicates each occurrence of zero in the given array and shifts the remaining
elements to the right while keeping the array size unchanged.

=head1 FUNCTIONS

=head2 duplicate_zeros($ints)

Returns a new array reference with each zero in C<$ints> duplicated and elements
shifted right within the original length.

=cut

signature_for duplicate_zeros => (
    method     => 0,
    positional => [ ArrayRef [Int] ],
);

sub duplicate_zeros ($ints) {
    my @arr   = @{$ints};
    my $zeros = scalar grep { $_ == 0 } @arr;

    my $i = $#arr;
    while ( $i >= 0 && $zeros > 0 ) {
        if ( $i + $zeros < scalar @arr ) {
            $arr[ $i + $zeros ] = $arr[$i];
        }
        if ( $arr[$i] == 0 ) {
            $zeros--;
            if ( $i + $zeros < scalar @arr ) {
                $arr[ $i + $zeros ] = 0;
            }
        }
        $i--;
    }

    return \@arr;
}

is_deeply( duplicate_zeros( [ 1, 0, 2, 3, 0, 4, 5, 0 ] ), [ 1, 0, 0, 2, 3, 0, 0, 4 ], 'Example 1' );
is_deeply( duplicate_zeros( [ 1, 2, 3 ] ),                [ 1, 2, 3 ],                'Example 2' );
is_deeply( duplicate_zeros( [ 0, 3, 0, 4, 5 ] ),          [ 0, 0, 3, 0, 0 ],          'Example 3' );
done_testing();
