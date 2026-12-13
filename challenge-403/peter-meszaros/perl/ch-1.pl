#!/usr/bin/env perl
#
=head1 Task 1: Odd Letters

Submitted by: Mohammad Sajid Anwar

You are given a positive integer. Write a script to convert each digit in the
given integer into its equivalent lowercase English word ('zero' to 'nine') and
return count of letters that appear odd number of times.

=head2 Example 1

    Input: $int = 5
    Output: 4

    Word: "five"
    Each letter (f,i,v,e) appears once, 4 odds.

=head2 Example 2

    Input: $int = 33
    Output: 0

    Word: "threethree"
    t,t,r: 2 times
    e: 4 times

    None odd times.

=head2 Example 3

    Input: $int = 12
    Output: 4

    Word: "onetwo"
    o: 2 times
    n,e,t,w: 1 time

    4 odds.

=head2 Example 4

    Input: $int = 204
    Output: 7

    Word: "twozerofour"

    o: 3 times
    r: 2 times
    t,w,z,e,f,u: 1 time

=head2 Example 5

    Input: $int = 123
    Output: 5

    Word: "onetwothree"

    o,t: 2 times
    e: 3 times
    n,w,h,r: 1 time

=cut

use strict;
use warnings;
use v5.44.0;
use Test2::V0 -no_srand => 1;
use Data::Dumper;
use constant { true => 1, false => 0 };

my @cases = (
    {int =>   5, out => 4, name => 'Example 1'},
    {int =>  33, out => 0, name => 'Example 2'},
    {int =>  12, out => 4, name => 'Example 3'},
    {int => 204, out => 7, name => 'Example 4'},
    {int => 123, out => 5, name => 'Example 5'},
);

sub odd_letters
{
    my $int = shift;

    my @words = (
        'zero',
        'one',
        'two',
        'three',
        'four',
        'five',
        'six',
        'seven',
        'eight',
        'nine',
    );

    my %count;
    for my $digit (split //, $int) {
        $count{$_}++ for split //, $words[$digit];
    }
    return scalar grep { $_ % 2 } values %count;
}

for my $case (@cases) {
    my $got = odd_letters($case->{int});
    is($got, $case->{out}, $case->{name});
}
done_testing();

exit 0;
