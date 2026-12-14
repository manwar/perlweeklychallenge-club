#!/usr/bin/env perl
#
=head1 Task 1: Vowel Extractor

Submitted by: Mohammad Sajid Anwar

You are given a string of lowercase English letters.  Write a script to filter
out every vowel (a, e, i, o, u) while preserving the relative order of all
remaining characters and return the resulting string, or an empty string if no
non-vowel characters remain.

=head2 Example 1

    Input: $str = "algorithm"
    Output: "lgrthm"

    The vowels 'a' and 'o' are removed, leaving 'l', 'g', 'r', 't', 'h', 'm' in order.

=head2 Example 2

    Input: $str = "uoiea"
    Output: ""

    Every character in the input is one of the five vowels, so all characters are dropped.

=head2 Example 3

    Input: $str = "rhythms"
    Output: "rhythms"

=head2 Example 4

    Input: $str = "baaabaa"
    Output: "bb"

=head2 Example 5

    Input: $str = "z"
    Output: "z"

=cut

use strict;
use warnings;
use v5.44.0;
use Test2::V0 -no_srand => 1;
use Data::Dumper;
use constant { true => 1, false => 0 };

my @cases = (
    {str => "algorithm", out => "lgrthm",  name => 'Example 1'},
    {str =>     "uoiea", out => "",        name => 'Example 2'},
    {str =>   "rhythms", out => "rhythms", name => 'Example 3'},
    {str =>   "baaabaa", out => "bb",      name => 'Example 4'},
    {str =>         "z", out => "z",       name => 'Example 5'},
);

sub vowel_extractor
{
    my $str = shift;
    $str =~ s/[aeiou]//g;
    return $str;
}

for my $case (@cases) {
    my $got = vowel_extractor($case->{str});
    is($got, $case->{out}, $case->{name});
}
done_testing();

exit 0;
