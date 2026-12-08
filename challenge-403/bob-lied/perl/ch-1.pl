#!/usr/bin/env perl
# vim:set ts=4 sw=4 sts=4 et ai wm=0 nu:
#=============================================================================
# Copyright (c) 2026, Bob Lied
#=============================================================================
# ch-1.pl Perl Weekly Challenge 403 Task 1  Odd Letters
#=============================================================================
# You are given a positive integer.  Write a script to convert each digit in
# the given integer into its equivalent lowercase English word (‘zero’ to
# ’nine’) and return count of letters that appear odd number of times.
# Example 1 Input: $int = 5
#           Output: 4
#   Word: "five"; Each letter (f,i,v,e) appears once, 4 odds.
# Example 2 Input: $int = 33
#           Output: 0
#   Word: "threethree": t,t,r: 2 times; e: 4 times.  None odd times.
# Example 3 Input: $int = 12
#           Output: 4
#   Word: "onetwo": o: 2 times; n,e,t,w: 1 time.  4 odds.
# Example 4 Input: $int = 204
#           Output: 7
#   Word: "twozerofour": o: 3 times; r: 2 times; t,w,z,e,f,u: 1 time.
# Example 5 Input: $int = 123
#           Output: 5
#   Word: "onetwothree": o,t: 2 times; e: 3 times; n,w,h,r: 1 time.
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

my @Numeral = (
    [ qw(z e r o  )  ],
    [ qw(o n e    )  ],
    [ qw(t w o    )  ],
    [ qw(t h r e e)  ],
    [ qw(f o u r  )  ],
    [ qw(f i v e  )  ],
    [ qw(s i x    ), ],
    [ qw(s e v e n), ],
    [ qw(e i g h t), ],
    [ qw(n i n e  ), ],
);

exit(!runTest()) if $DoTest;

say task($_) for @ARGV;

#=============================================================================
sub task($int)
{
    use List::MoreUtils qw/frequency/;

    my %f = frequency map { $Numeral[$_]->@* } split(//, $int);
    return scalar grep { $_ % 2 } values %f;
}

sub runTest
{
    use Test2::V1 -ipP;

    is( task(  5), 4, "Example 1");
    is( task( 33), 0, "Example 2");
    is( task( 12), 4, "Example 3");
    is( task(204), 7, "Example 4");
    is( task(123), 5, "Example 5");

    done_testing;
}
