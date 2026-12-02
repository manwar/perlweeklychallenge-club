#!/usr/bin/env perl
use v5.38;
use warnings;
use Type::Params -sigs;
use Types::Standard qw(ArrayRef Int Str Tuple);
use Test::More;

=head1 NAME

ch-2.pl - Circular String Rotations

=head1 SYNOPSIS

    perl ch-2.pl

=head1 DESCRIPTION

Solution for The Weekly Challenge 402, Task 2: Circular String Rotations.
Applies a sequence of circular shifts to a string. Direction 0 is left shift,
direction 1 is right shift.

=head1 FUNCTIONS

=head2 circular_rotations($str, $directions)

Returns the final string after applying all rotation operations.

=cut

signature_for circular_rotations => (
    method     => 0,
    positional => [ Str, ArrayRef [ ArrayRef [Int] ] ],
);

sub circular_rotations ( $str, $directions ) {
    my $len = length $str;
    return $str if $len <= 1;

    my $net_shift = 0;
    for my $op ( @{$directions} ) {
        my ( $dir, $amount ) = @{$op};
        if ( $dir == 1 ) {
            $net_shift += $amount;
        }
        else {
            $net_shift -= $amount;
        }
    }

    my $r = $net_shift % $len;
    $r = ( $r + $len ) % $len;
    return $str if $r == 0;

    # Right shift by $r: last $r chars move to the front
    return substr( $str, $len - $r, $r ) . substr( $str, 0, $len - $r );
}

is( circular_rotations( 'hello',   [ [ 1, 3 ],  [ 0, 3 ] ] ),           'hello',   'Example 1' );
is( circular_rotations( 'abcd',    [ [ 1, 6 ] ] ),                      'cdab',    'Example 2' );
is( circular_rotations( 'coding',  [ [ 0, 4 ],  [ 1, 2 ] ] ),           'dingco',  'Example 3' );
is( circular_rotations( 'planet',  [ [ 0, 11 ], [ 1, 4 ], [ 0, 2 ] ] ), 'netpla',  'Example 4' );
is( circular_rotations( 'z',       [ [ 0, 5 ],  [ 1, 9 ] ] ),           'z',       'Example 5' );
is( circular_rotations( 'jubilee', [ [ 0, 12 ], [ 1, 3 ], [ 0, 9 ] ] ), 'leejubi', 'Example 6' );
done_testing();
