#!/usr/bin/env perl
use v5.38;
use warnings;
use Type::Params -sigs;
use Types::Standard qw(ArrayRef Int);
use Test::More;

=head1 NAME

ch-1.pl - Missing Members

=head1 SYNOPSIS

    perl ch-1.pl

=head1 DESCRIPTION

Solution for The Weekly Challenge 242, Task 1: Missing Members.
Given two integer arrays, finds the unique sorted elements present in the
first array but missing from the second, and vice versa.

=head1 FUNCTIONS

=head2 find_missing_members($arr1, $arr2)

Takes two array references of integers C<$arr1> and C<$arr2>, and returns a
two-element list of array references: C<(\@missing_in_arr2, \@missing_in_arr1)>.

=cut

signature_for find_missing_members => (
    method     => 0,
    positional => [ ArrayRef [Int], ArrayRef [Int] ],
);

sub find_missing_members ( $arr1, $arr2 ) {
    my %in_arr1 = map { $_ => 1 } @{$arr1};
    my %in_arr2 = map { $_ => 1 } @{$arr2};

    my @missing_in_arr2 =
      sort { $a <=> $b } grep { !exists $in_arr2{$_} } keys %in_arr1;
    my @missing_in_arr1 =
      sort { $a <=> $b } grep { !exists $in_arr1{$_} } keys %in_arr2;

    return ( \@missing_in_arr2, \@missing_in_arr1 );
}

my ( $res1_a, $res1_b ) = find_missing_members( [ 1, 2, 3 ], [ 2, 4, 6 ] );
is_deeply( $res1_a, [ 1, 3 ], 'Example 1 - missing in arr2' );
is_deeply( $res1_b, [ 4, 6 ], 'Example 1 - missing in arr1' );

my ( $res2_a, $res2_b ) = find_missing_members( [ 1, 2, 3, 3 ], [ 1, 1, 2, 2 ] );
is_deeply( $res2_a, [3], 'Example 2 - missing in arr2' );
is_deeply( $res2_b, [],  'Example 2 - missing in arr1' );

done_testing();
