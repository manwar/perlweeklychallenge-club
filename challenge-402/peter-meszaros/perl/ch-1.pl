#!/usr/bin/env perl
#
=head1 Task 1: Letters Only Hex

Submitted by: Mohammad Sajid Anwar

You are given a string representing a decimal integer >= 1 without leading
zeros.  Write a script that to convert the given string into its uppercase
hexadecimal representation. Replace every digit '0' with the letter 'O', also
replace every digit '1' with the letter 'I'. The resulting string should only
contain characters: 'A', 'B', 'C', 'D', 'E', 'F', 'I', and 'O'.

=head2 Example 1

    Input: $expr = "16"
    Output: "IO"

=head2 Example 2

    Input: $expr = "10"
    Output: "A"

=head2 Example 3

    Input: $expr = "2748"
    Output: "ABC"

=head2 Example 4

    Input: $expr = "4098"
    Output: ""

    Hex equivalent: 1002 => IOO2
    Mostly valid characters (1, 0, 0), but fails because of a single '2'.

=cut

use strict;
use warnings;
use v5.44.0;
use Test2::V0 -no_srand => 1;
use Data::Dumper;
use constant { true => 1, false => 0 };

my @cases = (
    {expr =>   "16", out =>  "IO", name => "Example 1"},
    {expr =>   "10", out =>   "A", name => "Example 2"},
    {expr => "2748", out => "ABC", name => "Example 3"},
    {expr => "4098", out =>    "", name => "Example 4"},
);

sub letters_only_hex
{
    my $expr = shift;

    my $hex = uc sprintf("%X", $expr);

    return "" if $hex =~ /[^A-F10]/;
    $hex =~ s/0/O/g;
    $hex =~ s/1/I/g;
    return $hex;
}

for my $case (@cases) {
    my $got = letters_only_hex($case->{expr});
    is($got, $case->{out}, $case->{name});
}
done_testing();

exit 0;
