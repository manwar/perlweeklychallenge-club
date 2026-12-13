#!/usr/bin/env perl
use v5.38;
use warnings;
use Type::Params -sigs;
use Types::Standard qw(ArrayRef Int);
use Test::More;

=head1 NAME

ch-2.pl - Array Loops

=head1 SYNOPSIS

    perl ch-2.pl

=head1 DESCRIPTION

Solution for The Weekly Challenge 236, Task 2: Array Loops.
Counts the number of disjoint permutation loops in an array of unique integers,
where each loop is formed by following C<index -> arr[index]> until returning
to the starting index.

=head1 FUNCTIONS

=head2 find_loops($ints)

Takes an array reference of unique integers C<$ints> and returns the total
number of loops in the array.

=cut

signature_for find_loops => (
    method     => 0,
    positional => [ ArrayRef [Int] ],
);

sub find_loops ($ints) {
    my %visited;
    my $loop_count = 0;

    for my $i ( 0 .. $#{$ints} ) {
        next if exists $visited{$i};

        $loop_count++;
        my $current_index = $i;

        while ( !exists $visited{$current_index} ) {
            $visited{$current_index} = 1;
            $current_index = $ints->[$current_index];
        }
    }

    return $loop_count;
}

is(
    find_loops( [ 4, 6, 3, 8, 15, 0, 13, 18, 7, 16, 14, 19, 17, 5, 11, 1, 12, 2, 9, 10 ] ),
    3,
    'Example 1'
);
is(
    find_loops( [ 0, 1, 13, 7, 6, 8, 10, 11, 2, 14, 16, 4, 12, 9, 17, 5, 3, 18, 15, 19 ] ),
    6,
    'Example 2'
);
is(
    find_loops( [ 9, 8, 3, 11, 5, 7, 13, 19, 12, 4, 14, 10, 18, 2, 16, 1, 0, 15, 6, 17 ] ),
    1,
    'Example 3'
);
done_testing();
