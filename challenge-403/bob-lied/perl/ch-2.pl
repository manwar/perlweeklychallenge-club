#!/usr/bin/env perl
# vim:set ts=4 sw=4 sts=4 et ai wm=0 nu:
#=============================================================================
# Copyright (c) 2026, Bob Lied
#=============================================================================
# ch-2.pl Perl Weekly Challenge 403 Task 2  Balanced Number
#=============================================================================
# You are given a string containing only digits.  Write a script to find out
# if the given number is balanced. A string of digits is balanced if the sum
# of the digits at even indices is equal to the sum of digits at odd indices.
# Example 1 Input: $num = "11"
#           Output: true
# Example 2 Input: $num = "4202"
#           Output: true
# Example 3 Input: $num = "25"
#           Output: false
# Example 4 Input: $num = "937186"
#           Output: false
# Example 5 Input: $num = "998877"
#           Output: true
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

say $_ for @ARGV;   # TODO command line processing here

#=============================================================================
sub task($num)
{
    # Add all the evens, subtract all the odds, see if we get zero.
    my $sum = 0;
    for my ($i, $n) ( indexed split(//, $num) )
    {
        $sum += ( $i % 2 ) ? -$n : $n;
    }
    return $sum == 0;
}

sub runTest
{
    use Test2::V1 -ipP;

    is( task(    11),  true, "Example 1");
    is( task(  4202),  true, "Example 2");
    is( task(    25), false, "Example 3");
    is( task(937186), false, "Example 4");
    is( task(998877),  true, "Example 5");

    done_testing;
}
