#!/usr/bin/env perl
#
=head1 Task 1: Fractional Addition Substraction

Submitted by: Mohammad Sajid Anwar

You are given a string representing an expression of fraction addition and
substraction.  Write a script that returns the calculation result of given
expression in string format. If final result is an integer, change it to the
format of fraction that has a denominator 1.

=head2 Example 1

    Input: $expr = "1/2+3/2"
    Output: "2/1"

    1/2 + 3/2 => 4/2 => 2

    As specified by the rules, an integer result must be represented as a
    fraction with denominator 1, yielding "2/1".

=head2 Example 2

    Input: $expr = "-5/2-3/2"
    Output: "-4/1"

    -5/2 - 3/2 => -8/2 => -4 => "-4/1".

=head2 Example 3

    Input: $expr = "5/3-5/3"
    Output: "0/1"

    5/3 - 5/3 => 0/3
    Zero divided by any valid non-zero denominator reduces to "0/1".

=head2 Example 4

    Input: $expr = "10/10-1/10+2/5"
    Output: "13/10"

    10/10 - 1/10 + 2/5 => 9/10 + 4/10 => 13/10.
    13/10 is already irreducible, so the output is "13/10".

=head2 Example 5

    Input: $expr = "1/6+1/6+1/6"
    Output: "1/2"

    1/6 + 1/6 + 1/6 => 3/6 => 1/2

=cut

use strict;
use warnings;
use v5.44.0;
use Test2::V0 -no_srand => 1;
use Data::Dumper;
use constant { true => 1, false => 0 };

my @cases = (
    {expr => "1/2+3/2",        out => "2/1",   name => 'Example 1'},
    {expr => "-5/2-3/2",       out => "-4/1",  name => 'Example 2'},
    {expr => "5/3-5/3",        out => "0/1",   name => 'Example 3'},
    {expr => "10/10-1/10+2/5", out => "13/10", name => 'Example 4'},
    {expr => "1/6+1/6+1/6",    out => "1/2",   name => 'Example 5'},
);

sub gcd {
    my $x = shift;
    my $y = shift;

    while ($y) {
        ($x, $y) = ($y, $x % $y);
    }

    return $x;
}

sub fractional_addition_substraction
{
    my $expr = shift;

    my $res = eval $expr;

    my ($num, $frac) = split /\./, $res;
    return undef if $@;

    return "$num/1" unless defined $frac;

    my $den = 10 ** length($frac);
    $num = $num * $den + ($num < 0 ? -$frac : $frac);

    my $g = gcd(abs($num), $den);

    return ($num / $g) . "/" . ($den / $g);
}

for my $case (@cases) {
    my $got = fractional_addition_substraction($case->{expr});
    is($got, $case->{out}, $case->{name});
}
done_testing();

exit 0;
