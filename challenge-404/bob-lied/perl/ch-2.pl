#!/usr/bin/env perl
# vim:set ts=4 sw=4 sts=4 et ai wm=0 nu:
#=============================================================================
# Copyright (c) 2026, Bob Lied
#=============================================================================
# ch-2.pl Perl Weekly Challenge 404 Task 2  Total Distance
#=============================================================================
# You are given a string of lowercase English letters.  Write a script to
# compute the total distance a single pointer travels from index 0 to type
# each character sequentially. At each step, the move cost is the absolute
# difference between the current position and the next character’s position,
# assuming the keyboard layout 'qwertyuiopasdfghjklzxcvbnm'.

# Example 1 Input: $str = "top" Output: 9
#   't' (index 4) = | 0 - 4 | = 4
#   'o' (index 8) = | 4 - 8 | = 4
#   'p' (index 9) = | 9 - 8 | = 1
#   Total distance = 4 + 5 + 1 = 9
# Example 2 Input: $str = "reed" Output: 14
# Example 3 Input: $str = "zap" Output: 29
# Example 4 Input: $str = "qqq" Output: 0
# Example 5 Input: $str = "wer" Output: 3
#=============================================================================

use v5.44;


use Getopt::Long;
my $Verbose = false;
my $DoTest  = false;
my $Benchmark = 0;

GetOptions("test" => \$DoTest, "verbose" => \$Verbose, "benchmark:i" => \$Benchmark);
my $logger;
{
    use Log::Log4perl qw(:easy);
    Log::Log4perl->easy_init({ level => ($Verbose ? $DEBUG : $INFO ),
            layout => "%d{HH:mm:ss.SSS} %p{1} %m%n" });
    $logger = Log::Log4perl->get_logger();
}
#=============================================================================

exit(!runTest()) if $DoTest;
exit( runBenchmark($Benchmark) ) if $Benchmark;

say task($_) for @ARGV;

#=============================================================================
sub task($str)
{
    use List::Util qw/sum0/;
    use List::MoreUtils qw/slide/;  # Two at a time

    state $Order = 'qwertyuiopasdfghjklzxcvbnm';

    # Eliminate unexpected characters and turn into an array
    my @letter = split(//, $str =~ s/[^$Order]//gr );

    return index($Order, $letter[0]) + sum0
            slide { abs(index($Order, $a) - index($Order, $b) ) } @letter;
}

sub runTest
{
    use Test2::V1 -ipP;

    is( task( "top"),  9, "Example 1");
    is( task("reed"), 14, "Example 2");
    is( task( "zap"), 29, "Example 3");
    is( task( "qqq"),  0, "Example 4");
    is( task( "wer"),  3, "Example 5");

    done_testing;
}
