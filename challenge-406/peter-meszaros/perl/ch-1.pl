#!/usr/bin/env perl
#
=head1 Task 1: Abbreviation Magic

Submitted by: Mohammad Sajid Anwar

You are given a string of lowercase English letters.  Write a script to create
abbreviation of the given string using the expression: first_char + str(length
- 2) + last_char when the string size is > 2 otherwise keep it as is.

=head2 Example 1

    Input: $str = "dig"
    Output: "d1g"

=head2 Example 2

    Input: $str = "internationalization"
    Output: "i18n"

=head2 Example 3

    Input: $str = "weekly"
    Output: "w4y"

=head2 Example 4

    Input: $str = "perl"
    Output: "p2l"

=head2 Example 5

    Input: $str = "challenge"
    Output: "c7e"

=cut

use strict;
use warnings;
use v5.44.0;
use Test2::V0 -no_srand => 1;
use Data::Dumper;
use constant { true => 1, false => 0 };

my @cases = (
    {str => "dig",                  out => "d1g",  name => "Example 1"},
    {str => "internationalization", out => "i18n", name => "Example 2"},
    {str => "weekly",               out => "w4y",  name => "Example 3"},
    {str => "perl",                 out => "p2l",  name => "Example 4"},
    {str => "challenge",            out => "c7e",  name => "Example 5"},
);

sub abbreviation_magic
{
    my $str = shift;

    my $len = length($str);
    return $len <= 2 ? $str : substr($str, 0, 1) . ($len - 2) . substr($str, -1);
}

for my $case (@cases) {
    my $got = abbreviation_magic($case->{str});
    is($got, $case->{out}, $case->{name});
}
done_testing();

exit 0;

