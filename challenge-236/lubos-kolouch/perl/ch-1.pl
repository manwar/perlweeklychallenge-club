#!/usr/bin/env perl
use v5.38;
use warnings;
use Type::Params -sigs;
use Types::Standard qw(ArrayRef Int);
use Test::More;

=head1 NAME

ch-1.pl - Exact Change

=head1 SYNOPSIS

    perl ch-1.pl

=head1 DESCRIPTION

Solution for The Weekly Challenge 236, Task 1: Exact Change.
Determines whether it is possible to sell $5 juice to every customer in a
queue and return exact change using only the $5, $10, and $20 bills collected
so far, starting with no change in hand.

=head1 FUNCTIONS

=head2 can_sell_with_exact_change($bills)

Takes an array reference of integer bills C<$bills> (5, 10, or 20) and returns
C<1> if every customer can be given exact change, or C<0> otherwise.

=cut

signature_for can_sell_with_exact_change => (
    method     => 0,
    positional => [ ArrayRef [Int] ],
);

sub can_sell_with_exact_change ($bills) {
    my $five = 0;
    my $ten  = 0;

    for my $bill ( @{$bills} ) {
        if ( $bill == 5 ) {
            $five++;
        }
        elsif ( $bill == 10 ) {
            return 0 if $five == 0;
            $five--;
            $ten++;
        }
        else {
            if ( $ten > 0 && $five > 0 ) {
                $ten--;
                $five--;
            }
            elsif ( $five >= 3 ) {
                $five -= 3;
            }
            else {
                return 0;
            }
        }
    }

    return 1;
}

is( can_sell_with_exact_change( [ 5, 5, 5, 10, 20 ] ),  1, 'Example 1' );
is( can_sell_with_exact_change( [ 5, 5, 10, 10, 20 ] ), 0, 'Example 2' );
is( can_sell_with_exact_change( [ 5, 5, 5, 20 ] ),      1, 'Example 3' );
done_testing();
