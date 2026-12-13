#!/usr/bin/env perl
#
=head1 Task 2: Balanced Number

Submitted by: Mohammad Sajid Anwar

You are given a string containing only digits.  Write a script to find out if
the given number is balanced. A string of digits is balanced if the sum of the
digits at even indices is equal to the sum of digits at odd indices.

=head2 Example 1

    Input: $num = "11"
    Output: true

    Odd: 1
    Even: 1

=head2 Example 2

    Input: $num = "4202"
    Output: true

    Odd:  4,0 => 4 + 0 => 4
    Even: 2,2 => 2 + 2 => 4

=head2 Example 3

    Input: $num = "25"
    Output: false

=head2 Example 4

    Input: $num = "937186"
    Output: false

    Odd: 9,7,8 => 9 + 7 + 8 => 24
    Even: 3,1,6 => 3 + 1 + 6 => 10

=head2 Example 5

    Input: $num = "998877"
    Output: true

=cut

use strict;
use warnings;
use v5.44.0;
use Test2::V0 -no_srand => 1;
use Data::Dumper;
use constant { true => 1, false => 0 };

my @cases = (
    {num =>     "11", out => true,  name => 'Example 1'},
    {num =>   "4202", out => true,  name => 'Example 2'},
    {num =>     "25", out => false, name => 'Example 3'},
    {num => "937186", out => false, name => 'Example 4'},
    {num => "998877", out => true,  name => 'Example 5'},
);

sub balanced_number
{
    my $num = shift;
    my $odd_sum  = 0;
    my $even_sum = 0;

    for my $i (0 .. length($num) - 1) {
        my $digit = substr($num, $i, 1);
        if ($i % 2 == 0) {
            $even_sum += $digit;
        } else {
            $odd_sum += $digit;
        }
    }

    return $odd_sum == $even_sum;
}

for my $case (@cases) {
    my $got = balanced_number($case->{num});
    is($got, $case->{out}, $case->{name});
}
done_testing();

exit 0;
