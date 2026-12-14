#!/usr/bin/env perl
#
=head1 Task 2: Total Distance

Submitted by: Mohammad Sajid Anwar

You are given a string of lowercase English letters.  Write a script to compute
the total distance a single pointer travels from index 0 to type each character
sequentially. At each step, the move cost is the absolute difference between
the current position and the next character's position, assuming the keyboard
layout 'qwertyuiopasdfghjklzxcvbnm'.

=head2 Example 1

    Input: $str = "top"
    Output: 9

    't' (index 4) = | 0 - 4 | = 4
    'o' (index 8) = | 4 - 8 | = 4
    'p' (index 9) = | 9 - 8 | = 1
    Total distance = 4 + 5 + 1 = 9

=head2 Example 2

    Input: $str = "reed"
    Output: 14

    'r' (index 3)  = | 0 - 3  | = 3
    'e' (index 2)  = | 3 - 2  | = 1
    'e' (index 2)  = | 2 - 2  | = 0
    'd' (index 12) = | 2 - 12 | = 10
    Total distance = 3 + 1 + 0 + 10 = 14

=head2 Example 3

    Input: $str = "zap"
    Output: 29

    'z' (index 19) = | 0 - 19| = 19
    'a' (index 10) = |19 - 10| = 9
    'p' (index 9)  = |10 - 9 | = 1
    Total distance = 19 + 9 + 1 = 29

=head2 Example 4

    Input: $str = "qqq"
    Output: 0

    'q' (index 0). Each 'q' in "qqq" is already at index 0, giving costs |0 - 0| = 0 for each step.
    Total distance = 0 + 0 + 0 = 0

=head2 Example 5

    Input: $str = "wer"
    Output: 3

    'w' (index 1) = |0 - 1| = 1
    'e' (index 2) = |1 - 2| = 1
    'r' (index 3) = |2 - 3| = 1
    Total distance = 1 + 1 + 1 = 3

=cut

use strict;
use warnings;
use v5.44.0;
use Test2::V0 -no_srand => 1;
use Data::Dumper;
use constant { true => 1, false => 0 };

my @cases = (
    {str =>  "top", out =>  9, name => 'Example 1'},
    {str => "reed", out => 14, name => 'Example 2'},
    {str =>  "zap", out => 29, name => 'Example 3'},
    {str =>  "qqq", out =>  0, name => 'Example 4'},
    {str =>  "wer", out =>  3, name => 'Example 5'}
);

my %layout = (
    q =>  0,
    w =>  1,
    e =>  2,
    r =>  3,
    t =>  4,
    y =>  5,
    u =>  6,
    i =>  7,
    o =>  8,
    p =>  9,
    a => 10,
    s => 11,
    d => 12,
    f => 13,
    g => 14,
    h => 15,
    j => 16,
    k => 17,
    l => 18,
    z => 19,
    x => 20,
    c => 21,
    v => 22,
    b => 23,
    n => 24,
    m => 25,
);

sub total_distance
{
    my $str = shift;
    my $pos = 0;
    my $total = 0;

    for my $c (split //, $str) {
        my $next = $layout{$c};
        $total += abs($pos - $next);
        $pos = $next;
    }
    return $total;
}

for my $case (@cases) {
    my $got = total_distance($case->{str});
    is($got, $case->{out}, $case->{name});
}
done_testing();

exit 0;
