#!/usr/bin/env perl
#
=head1 Task 1: Single Character Delta

Submitted by: Mohammad Sajid Anwar

You are given two strings, $source and $target. Write a script if you can
transform $source into $target using exactly one of the following operations.

    Insert: add one character into $source to form $target
    Delete: Remove one character from $source to form $target
    Replace: Change one character in $source to a different character to form $target

=head2 Example 1

    Input: $source = "ab"
           $target = "acb"
    Output: true

    Insert 'c' in 'ab'.

=head2 Example 2

    Input: $source = "1203"
           $target = "1213"
    Output: true

    Replace '0' with '1' in '1203'.

=head2 Example 3

    Input: $source = "a"
           $target = ""
    Output: true

    Delete 'a' from 'a'.

=head2 Example 4

    Input: $source = "cab"
           $target = "ad"
    Output: false

    Requires more than one edit.

=head2 Example 5

    Input: $source = "abc"
           $target = "abc"
    Output: false

    Zero edits needed.

=cut

use strict;
use warnings;
use v5.44.0;
use Test2::V0 -no_srand => 1;
use Data::Dumper;
use constant { true => 1, false => 0 };

my @cases = (
    {source =>   "ab", target =>  "acb", out =>  true, name => 'Example 1'},
    {source => "1203", target => "1213", out =>  true, name => 'Example 2'},
    {source =>    "a", target =>     "", out =>  true, name => 'Example 3'},
    {source =>  "cab", target =>   "ad", out => false, name => 'Example 4'},
    {source =>  "abc", target =>  "abc", out => false, name => 'Example 5'},
);

sub single_character_delta
{
    my $source = shift;
    my $target = shift;

    my $lensrc = length($source);
    my $lentgt = length($target);

    return false if $source eq $target || abs($lensrc - $lentgt) > 1;

    if ($lensrc == $lentgt) {
        my $diff = 0;
        for my $i (0 .. $lensrc - 1) {
            $diff++ if substr($source, $i, 1) ne substr($target, $i, 1);
            return false if $diff > 1;
        }
    } else {
        my ($shorter, $longer, $len_short) =
            $lensrc < $lentgt ? ($source, $target, $lensrc) :
                                ($target, $source, $lentgt);
        for my $i (0 .. $len_short - 1) {
            return substr($shorter, $i) eq substr($longer, $i + 1)
                if substr($shorter, $i, 1) ne substr($longer, $i, 1);
        }
    }

    return true;
}

for my $case (@cases) {
    my $got = single_character_delta($case->{source}, $case->{target});
    is($got, $case->{out}, $case->{name});
}
done_testing();

exit 0;

