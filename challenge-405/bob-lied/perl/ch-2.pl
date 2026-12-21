#!/usr/bin/env perl
# vim:set ts=4 sw=4 sts=4 et ai wm=0 nu:
#=============================================================================
# Copyright (c) 2026, Bob Lied
#=============================================================================
# ch-2.pl Perl Weekly Challenge 405 Task 2 Substring Counter
#=============================================================================
# You are given a string of lowercase English letters.  Write a script to find
# the total count of contiguous non-empty substrings whose characters are all
# identical. Each positional occurrence of a uniform substring is counted
# separately by summing over every consecutive run of matching characters.
# Example 1 Input: $str = "zzzz"
#           Output: 10
#   Substrings ("z" × 4, "zz" × 3, "zzz" × 2, "zzzz" × 1) => 10.
# Example 2 Input: $str = "abcd"
#           Output: 4
#   Substrings ("a", "b", "c", "d") have one distinct letter => 4.
# Example 3 Input: $str = "xxyyxx"
#           Output: 9
#   Substrings ("xx", "yy", "xx") have lengths 2, 2, and 2.
#   Each contributes (2 x 3)/2 = 3 substrings => 3 + 3 + 3 = 9.
# Example 4 Input: $str = "bbbabbb"
#           Output: 13
# Example 5 Input: $str = "m"
#           Output: 1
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

say task($_) for @ARGV;

#=============================================================================
sub task($str)
{
    use List::Util qw/sum0/;

    my @x = ($str =~ m/((.)\2*)/g);
    my @even = map { $_ * 2 } 0 .. $#x/2;

    return sum0 map { my $n = length($_); (($n)*($n+1))/2 } @x[@even];
}

sub runTest
{
    use Test2::V1 -ipP;

    is( task(   "zzzz"), 10, "Example 1");
    is( task(   "abcd"),  4, "Example 2");
    is( task( "xxyyxx"),  9, "Example 3");
    is( task("bbbabbb"), 13, "Example 4");
    is( task(      "m"),  1, "Example 5");

    done_testing;
}
