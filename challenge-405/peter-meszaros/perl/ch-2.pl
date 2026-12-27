#!/usr/bin/env perl
#
=head1 Task 2: Substring Counter

Submitted by: Mohammad Sajid Anwar

You are given a string of lowercase English letters. Write a script to find
the total count of contiguous non-empty substrings whose characters are all
identical. Each positional occurrence of a uniform substring is counted
separately by summing over every consecutive run of matching characters.

=head2 Example 1

    Input: $str = "zzzz"
    Output: 10

    Substrings ("z" x 4, "zz" x 3, "zzz" x 2, "zzzz" x 1) => 10.

=head2 Example 2

    Input: $str = "abcd"
    Output: 4

    Substrings ("a", "b", "c", "d") have one distinct letter => 4.

=head2 Example 3

    Input: $str = "xxyyxx"
    Output: 9

    Substrings ("xx", "yy", "xx") have lengths 2, 2, and 2.
    Each contributes (2 x 3)/2 = 3 substrings => 3 + 3 + 3 = 9.

=head2 Example 4

    Input: $str = "bbbabbb"
    Output: 13

    "bbb" (3 -> 6 substrings)
    "a" (1 -> 1 substring)
    "bbb" (3 -> 6 substrings)
    6 + 1 + 6 = 13

=head2 Example 5

    Input: $str = "m"
    Output: 1

=cut

use strict;
use warnings;
use v5.44.0;
use Test2::V0 -no_srand => 1;
use Data::Dumper;
use constant { true => 1, false => 0 };

my @cases = (
    {str =>    "zzzz", out => 10, name => 'Example 1'},
    {str =>    "abcd", out =>  4, name => 'Example 2'},
    {str =>  "xxyyxx", out =>  9, name => 'Example 3'},
    {str => "bbbabbb", out => 13, name => 'Example 4'},
    {str =>       "m", out =>  1, name => 'Example 5'},
    {str =>       "",  out =>  0, name => 'Example 6'},
);

sub substring_counter
{
    my $str = shift;

    my $total = 0;
    $str =~ s/((.)\2*)/$total += length($1) * (length($1) + 1) \/ 2;""/ge;

    return $total;
}

for my $case (@cases) {
    my $got = substring_counter($case->{str});
    is($got, $case->{out}, $case->{name});
}
done_testing();

exit 0;

