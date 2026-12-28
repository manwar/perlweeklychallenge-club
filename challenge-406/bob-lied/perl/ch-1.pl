#!/usr/bin/env perl
# vim:set ts=4 sw=4 sts=4 et ai wm=0 nu:
#=============================================================================
# Copyright (c) 2026, Bob Lied
#=============================================================================
# ch-1.pl Perl Weekly Challenge 406 Task 1  Abbreviation Magic
#=============================================================================
# You are given a string of lowercase English letters.  Write a script to
# create abbreviation of the given string using the expression:
# first_char + str(length - 2) + last_char
# when the string size is > 2 otherwise keep it as is.
# Example 1 Input: $str = "dig" Output: "d1g"
# Example 2 Input: $str = "internationalization" Output: "i18n"
# Example 3 Input: $str = "weekly" Output: "w4y"
# Example 4 Input: $str = "perl" Output: "p2l"
# Example 5 Input: $str = "challenge" Output: "c7e"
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

say task($_) for ( @ARGV );

#=============================================================================
sub task($str)
{
    my $midSize = length($str) - 2;

    if ( $midSize > 0 )
    {
        # Option 1: Extract first and last character
        # $str = ( substr($str, 0, 1) .$midSize. substr($str, -1) );

        # Or, replace all but outside characters with length, only one substr operation
        substr($str, 1, $midSize, $midSize);
    }
    return $str;
}

sub runTest
{
    use Test2::V1 -ipP;

    is( task(                 "dig"),  "d1g", "Example 1");
    is( task("internationalization"), "i18n", "Example 2");
    is( task(              "weekly"),  "w4y", "Example 3");
    is( task(                "perl"),  "p2l", "Example 4");
    is( task(           "challenge"),  "c7e", "Example 5");

    done_testing;
}
