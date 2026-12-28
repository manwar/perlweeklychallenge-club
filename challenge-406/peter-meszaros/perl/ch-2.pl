#!/usr/bin/env perl
#
=head1 Task 2: Equal Score

Submitted by: Mohammad Sajid Anwar

You are given a string of lowercase English letters.  The score of a string is
the sum of the positions of its characters in the alphabet, where 'a' = 1, 'b'
= 2, ..., 'z' = 26.  Write a script to find out if there exists an index i such
that the given string can be split into two non-empty substrings str[0..i] and
str[(i + 1)..(n - 1)] that have equal scores. The score of a string is the sum
of the positions of its characters in the alphabets: a=1, b=2 etc.

=head2 Example 1

    Input: $str = "aa"
    Output: true

    Split at i = 0: Left "b" = 2, Right "b" = 2

=head2 Example 2

    Input: $str = "az"
    Output: false

    Split at i = 0: Left "a" = 1, Right "z" = 26

=head2 Example 3

    Input: $str = "fcba"
    Output: true

    Split at i = 0: Left "f" = 6 (length 1), Right "cba" = 3 + 2 + 1 = 6 (length 3)

=head2 Example 4

    Input: $str = "aaaa"
    Output: true

    Split at i = 1: Left "aa" = 1 + 1 = 2, Right "aa" = 1 + 1 = 2

=head2 Example 5

    Input: $str = "abed"
    Output: false

    i = 0: Left "a" = 1, Right "bed" = 11
    i = 1: Left "ab" = 3, Right "ed" = 9
    i = 2: Left "abe" = 8, Right "d" = 4

=cut

use strict;
use warnings;
use v5.44.0;
use Test2::V0 -no_srand => 1;
use Data::Dumper;
use constant { true => 1, false => 0 };
use List::Util qw/sum0/;

my @cases = (
    {str => "aa",   out =>  true, name => 'Example 1'},
    {str => "az",   out => false, name => 'Example 2'},
    {str => "fcba", out =>  true, name => 'Example 3'},
    {str => "aaaa", out =>  true, name => 'Example 4'},
    {str => "abed", out => false, name => 'Example 5'},
);

sub equal_score
{
    my $str = shift;

    my $len = length($str);
    my @scores = map {ord($_) - ord('a') + 1} split //, $str;
    
    for my $i (1 .. $len - 1) {
        return true if sum0(@scores[0 .. $i - 1]) == sum0(@scores[$i .. $#scores]);
    }

    return false;
}

for my $case (@cases) {
    my $got = equal_score($case->{str});
    is($got, $case->{out}, $case->{name});
}
done_testing();

exit 0;
