#!/usr/bin/env perl
# vim:set ts=4 sw=4 sts=4 et ai wm=0 nu:
#=============================================================================
# Copyright (c) 2026, Bob Lied
#=============================================================================
# ch-1.pl Perl Weekly Challenge 402 Task 1  Letters Only Hex
#=============================================================================
# You are given a string representing a decimal integer >= 1 without leading
# zeros.  Write a script that to convert the given string into its uppercase
# hexadecimal representation. Replace every digit ‘0’ with the letter ‘O’,
# also replace every digit ‘1’ with the letter ‘I’. The resulting string
# should only contain characters: ‘A’, ‘B’, ‘C’, ‘D’, ‘E’, ‘F’, ‘I’, and ‘O’.
# Example 1 Input: $expr = "16"
#           Output: "IO"
# Example 2 Input: $expr = "10"
#           Output: "A"
# Example 3 Input: $expr = "2748"
#           Output: "ABC"
# Example 4 Input: $expr = "4098"
#           Output: ""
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
sub task($expr)
{
    (my $hex = sprintf("%X", $expr)) =~ tr/10/IO/;
    return ($hex =~ m/[0-9]/) ? "" : $hex;
}

sub runTest
{
    use Test2::V1 -ipP;

    is( task("16"), "IO", "Example 1");
    is( task("10"), "A", "Example 2");
    is( task("2748"), "ABC", "Example 3");
    is( task("4098"), "", "Example 4");

    done_testing;
}
