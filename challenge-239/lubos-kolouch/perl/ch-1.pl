#!/usr/bin/env perl
use v5.38;
use warnings;
use Type::Params -sigs;
use Types::Standard qw(ArrayRef Str);
use Test::More;

=head1 NAME

ch-1.pl - Same String

=head1 SYNOPSIS

    perl ch-1.pl

=head1 DESCRIPTION

Solution for The Weekly Challenge 239, Task 1: Same String.
Given two arrays of strings, determines whether the word created by
concatenating the elements of each array is identical.

=head1 FUNCTIONS

=head2 same_string($arr1, $arr2)

Returns C<1> if concatenating C<@{$arr1}> produces the same string as
concatenating C<@{$arr2}>, or C<0> otherwise.

=cut

signature_for same_string => (
    method     => 0,
    positional => [ ArrayRef [Str], ArrayRef [Str] ],
);

sub same_string ( $arr1, $arr2 ) {
    return ( join q{}, @{$arr1} ) eq ( join q{}, @{$arr2} ) ? 1 : 0;
}

is( same_string( [qw(ab c)],    [qw(a bc)] ),  1, 'Test Case 1' );
is( same_string( [qw(ab c)],    [qw(ac b)] ),  0, 'Test Case 2' );
is( same_string( [qw(ab cd e)], [qw(abcde)] ), 1, 'Test Case 3' );

done_testing();
