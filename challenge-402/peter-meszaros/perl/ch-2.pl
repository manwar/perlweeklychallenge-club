#!/usr/bin/env perl
#
=head1 Task 2: Circular String Rotations

Submitted by: Mohammad Sajid Anwar

You are given a string containing lowercase English letters and directions
array in the form [direction, amount]. The direction 0 is left shift and
direction 1 is right shift.  Write a script to apply the sequence of left and
right rotations to the given string and return the final string.

=head2 Example 1

    Input: $str = "hello"
           @directions = ([1, 3], [0, 3])
    Output: "hello"

    Operation 1: [1,3]
    Right 1: "ohell"
    Right 2: "lohel"
    Right 3: "llohe"

    Operation 2: [0, 3]
    Left 1: "lohel"
    Left 2: "ohell"
    Left 3: "hello"

=head2 Example 2

    Input: $str = "abcd"
           @directions = ([1, 6])
    Output: "cdab"

=head2 Example 3

    Input: $str = "coding"
           @directions = ([0, 4], [1, 2])
    Output: "dingco"

=head2 Example 4

    Input: $str = "planet"
           @directions = ([0, 11], [1, 4], [0, 2])
    Output: "netpla"

=head2 Example 5

    Input: $str = "z"
           @directions = ([0, 5], [1, 9])
    Output: "z"

=head2 Example 6

    Input: $str = "jubilee"
           @directions = ([0, 12], [1, 3], [0, 9])
    Output: "leejubi"

=cut

use strict;
use warnings;
use v5.44.0;
use Test2::V0 -no_srand => 1;
use Data::Dumper;
use constant { true => 1, false => 0 };

my @cases = (
    {str => "hello",   directions => [[1, 3], [0, 3]],          out => "hello",   name => "Example 1"},
    {str => "abcd",    directions => [[1, 6]],                  out => "cdab",    name => "Example 2"},
    {str => "coding",  directions => [[0, 4], [1, 2]],          out => "dingco",  name => "Example 3"},
    {str => "planet",  directions => [[0, 11], [1, 4], [0, 2]], out => "netpla",  name => "Example 4"},
    {str => "z",       directions => [[0, 5], [1, 9]],          out => "z",       name => "Example 5"},
    {str => "jubilee", directions => [[0, 12], [1, 3], [0, 9]], out => "leejubi", name => "Example 6"},
);

sub circular_string_rotations
{
    my $str = shift;
    my $dir = shift;

    my $len = length($str);
    return $str if $len <= 1;

    for my $d (@$dir) {
        my ($direction, $amount) = @$d;
        $amount %= $len;

        if ($direction == 0) {
            $str = substr($str, $amount) . substr($str, 0, $amount);
        } elsif ($direction == 1) {
            $str = substr($str, -$amount) . substr($str, 0, $len - $amount);
        }
    }
    return $str;
}

for my $case (@cases) {
    my $got = circular_string_rotations($case->{str}, $case->{directions});
    is($got, $case->{out}, $case->{name});
}
done_testing();

exit 0;


