#!/usr/bin/env perl
use v5.38;
use warnings;
use Type::Params -sigs;
use Types::Standard qw(ArrayRef Int);
use Test::More;

=head1 NAME

ch-2.pl - Prime Order

=head1 SYNOPSIS

    perl ch-2.pl

=head1 DESCRIPTION

Solution for The Weekly Challenge 241, Task 2: Prime Order.
Sorts an array of unique positive integers greater than 2 in ascending
order of the count of their prime factors, tie-breaking by ascending value.

=head1 FUNCTIONS

=head2 prime_factors($n)

Returns an arrayref of the prime factors of integer C<$n> (with multiplicity).

=head2 sort_by_prime_factors($nums)

Returns an arrayref of integers from C<$nums> sorted by prime factor count,
then by numeric value.

=cut

signature_for prime_factors => (
    method     => 0,
    positional => [Int],
);

sub prime_factors ($n) {
    my @factors;
    while ( $n % 2 == 0 ) {
        push @factors, 2;
        $n /= 2;
    }
    my $i = 3;
    while ( $i * $i <= $n ) {
        while ( $n % $i == 0 ) {
            push @factors, $i;
            $n /= $i;
        }
        $i += 2;
    }
    push @factors, $n if $n > 2;
    return \@factors;
}

signature_for sort_by_prime_factors => (
    method     => 0,
    positional => [ ArrayRef [Int] ],
);

sub sort_by_prime_factors ($nums) {
    my @sorted_nums = sort {
        scalar( @{ prime_factors($a) } ) <=> scalar( @{ prime_factors($b) } )
            || $a <=> $b
    } @{$nums};
    return \@sorted_nums;
}

is_deeply( sort_by_prime_factors( [ 11, 8, 27, 4 ] ), [ 11, 4, 8, 27 ], 'Example 1' );
done_testing();
