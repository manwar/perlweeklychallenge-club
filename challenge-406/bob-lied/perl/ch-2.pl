#!/usr/bin/env perl
# vim:set ts=4 sw=4 sts=4 et ai wm=0 nu:
#=============================================================================
# Copyright (c) 2026, Bob Lied
#=============================================================================
# ch-2.pl Perl Weekly Challenge 406 Task 2  Equal Score
#=============================================================================
# You are given a string of lowercase English letters.  The score of a
# string is the sum of the positions of its characters in the alphabet,
# where 'a' = 1, 'b' = 2, …, 'z' = 26.  Write a script to find out if
# there exists an index i such that the given string can be split into
# two non-empty substrings str[0..i] and str[(i + 1)..(n - 1)] that have
# equal scores. The score of a string is the sum of the positions of its
# characters in the alphabets: a=1, b=2 etc.
# Example 1 Input: $str = "aa" Output: true
#   Split at i = 0: Left "a" = 1, Right "a" = 1
# Example 2 Input: $str = "az" Output: false
#   Split at i = 0: Left "a" = 1, Right "z" = 26
# Example 3 Input: $str = "fcba" Output: true
#   Split at i = 0: Left "f" = 6 (length 1), Right "cba" = 3 + 2 + 1 = 6 (length 3)
# Example 4 Input: $str = "aaaa" Output: true
#   Split at i = 1: Left "aa" = 1 + 1 = 2, Right "aa" = 1 + 1 = 2
# Example 5 Input: $str = "abed" Output: false
#=============================================================================

use v5.44;


use Getopt::Long;
my $Verbose = false;
my $DoTest  = false;

GetOptions("test" => \$DoTest, "verbose" => \$Verbose);
my $logger;
{
    use Log::Log4perl qw(:easy);
    Log::Log4perl->easy_init({ level => ($Verbose ? $DEBUG : $INFO ),
            layout => "%d{HH:mm:ss.SSS} %p{1} %m%n" });
    $logger = Log::Log4perl->get_logger();
}
#=============================================================================

exit(!runTest()) if $DoTest;

for ( @ARGV )
{
    say task($_) ? "true" : "false";
}

#=============================================================================
sub task($str)
{
    # Convert into a list of letter values
    my @score = do {
        use constant BASE => ord("a") - 1;
        map { ord($_) - BASE } split(//, $str);
    };

    # Score of left and right sides, initially all on right
    my ($left, $right) = do {
        use List::Util qw/sum0/;
        (0, sum0(@score));
    };

    # Move scores from right to left and check for balance.
    while ( @score && $left != $right )
    {
        $left  += (my $weight = shift @score);
        $right -= $weight;
    }
    return $left == $right;
}

sub runTest
{
    use Test2::V1 -ipP;
    is( task(  "aa"),  true, "Example 1");
    is( task(  "az"), false, "Example 2");
    is( task("fcba"),  true, "Example 3");
    is( task("aaaa"),  true, "Example 4");
    is( task("abed"), false, "Example 5");

    done_testing;
}
