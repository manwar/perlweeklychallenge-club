#!/usr/bin/env perl
# vim:set ts=4 sw=4 sts=4 et ai wm=0 nu:
#=============================================================================
# Copyright (c) 2026, Bob Lied
#=============================================================================
# ch-1.pl Perl Weekly Challenge 404 Task 1  Vowel Extractor
#=============================================================================
# You are given a string of lowercase English letters.  Write a script to
# filter out every vowel (a, e, i, o, u) while preserving the relative order
# of all remaining characters and return the resulting string, or an empty
# string if no non-vowel characters remain.
# Example 1 Input: $str = "algorithm" Output: "lgrthm"
# Example 2 Input: $str = "uoiea" Output: ""
# Example 3 Input: $str = "rhythms" Output: "rhythms"
# Example 4 Input: $str = "baaabaa" Output: "bb"
# Example 5 Input: $str = "z" Output: "z"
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
    $str =~ tr/aeiou//dr;
}

sub runTest
{
    use Test2::V1 -ipP;

    is( task("algorithm"),  "lgrthm", "Example 1");
    is( task(    "uoiea"),        "", "Example 2");
    is( task(  "rhythms"), "rhythms", "Example 3");
    is( task(   "baabaa"),      "bb", "Example 4");
    is( task(        "z"),       "z", "Example 5");

    done_testing;
}
