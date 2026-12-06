#!/usr/bin/env perl
# vim:set ts=4 sw=4 sts=4 et ai wm=0 nu:
#=============================================================================
# Copyright (c) 2026, Bob Lied
#=============================================================================
# ch-2.pl Perl Weekly Challenge 402 Task 2  Circular String Rotations
#=============================================================================
# You are given a string containing lowercase English letters and directions
# array in the form [direction, amount]. The direction 0 is left shift and
# direction 1 is right shift.  Write a script to apply the sequence of left
# and right rotations to the given string and return the final string.
# Example 1 Input: $str = "hello" @directions = ([1, 3], [0, 3])
#           Output: "hello"
#   Operation 1: [1,3] Right 3: "llohe"
#   Operation 2: [0, 3] Left 3: "hello"
#
# Example 2 Input: $str = "abcd" @directions = ([1, 6])
#           Output: "cdab"
# Example 3 Input: $str = "coding" @directions = ([0, 4], [1, 2])
#           Output: "dingco"
# Example 4 Input: $str = "planet" @directions = ([0, 11], [1, 4], [0, 2])
#           Output: "netpla"
# Example 5 Input: $str = "z" @directions = ([0, 5], [1, 9])
#           Output: "z"
# Example 6 Input: $str = "jubilee" @directions = ([0, 12], [1, 3], [0, 9])
#           Output: "leejubi"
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

# Example 1 as command line:  ch-1 hello 1,3 0,3
my $Str = shift;
my @Direction = map { [ split(',', $_) ] } @ARGV;
say task($Str, @Direction);

#=============================================================================
sub task($str, @directions)
{
    my $len = length($str);
    my $start = 0;

    for ( @directions )
    {
        $start += ($_->[0] ? -1 : 1) * ($_->[1] % $len);
        $logger->debug("[@{$_}] start=$start");
    }
    $start %= $len;

    $logger->debug("start=$start [", substr($str, $start), "] [", substr($str, 0, $start),"]");
    return substr($str, $start) . substr($str, 0, $start);
}

sub runTest
{
    use Test2::V1 -ipP;

    is( task(  "hello", [1, 3], [0, 3]),            "hello", "Example 1");
    is( task(   "abcd", [1, 6]),                     "cdab", "Example 2");
    is( task( "coding", [0, 4], [1, 2]),           "dingco", "Example 3");
    is( task( "planet", [0, 11], [1, 4], [0, 2]),  "netpla", "Example 4");
    is( task(      "z", [0, 5], [1, 9]),                "z", "Example 5");
    is( task("jubilee", [0, 12], [1, 3], [0, 9]), "leejubi", "Example 6");

    is( task("abcde", [1,3], [1,3], [1,3]), "bcdea", "Repeated right shifts wrap");
    is( task("abcde", [0,3], [0,3], [0,3]), "eabcd", "Repeated left shifts wrap");
    is( task("abcde", [1,9]), "bcdea", "Big right shift wraps");
    is( task("abcde", [0,9]), "eabcd", "Big left shift wraps");

    done_testing;
}
