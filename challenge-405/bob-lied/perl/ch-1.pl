#!/usr/bin/env perl
# vim:set ts=4 sw=4 sts=4 et ai wm=0 nu:
#=============================================================================
# Copyright (c) 2026, Bob Lied
#=============================================================================
# ch-1.pl Perl Weekly Challenge 405 Task 1  Single Character Delta
#=============================================================================
# You are given two strings, $source and $target.  Write a script if you can
# transform $source into $target using exactly one of the following operations.
#   Insert: add one character into $source to form $target
#   Delete: Remove one character from $source to form $target
#   Replace: Change one character in $source to a different character to form $target
# Example 1 Input: $source = "ab" $target = "acb"
#           Output: true
#   Insert 'c' in 'ab'.
# Example 2 Input: $source = "1203" $target = "1213"
#           Output: true
#   Replace '0' with '1' in '1203'.
# Example 3 Input: $source = "a" $target = ""
#           Output: true
#   Delete 'a' from 'a'.
# Example 4 Input: $source = "cab" $target = "ad
#           Output: false
#   Requires more than one edit.
# Example 5 Input: $source = "abc" $target = "abc"
#           Output: false
#   Zero edits needed.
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

say task(@ARGV);

#=============================================================================
sub task($source, $target)
{
    use List::Util qw/sum0/; use List::MoreUtils qw/pairwise/;

    # Combine add/delete cases: adding to the shorter string is the same
    # as deleting from the longer string, so swap.
    my ( $srcLen, $targLen) = ( length($source), length($target) );
    if ( $targLen > $srcLen )
    {
        ($source, $target) = ( $target, $source);
        ($srcLen, $targLen) = ( $targLen, $srcLen);
    }

    if ( $srcLen == $targLen )
    {
        # Is there only one character that is different?
        my @source = split(//, $source);
        my @target = split(//, $target);
        return 1 == sum0 pairwise { $a ne $b } @source, @target;
    }
    elsif ( $srcLen == $targLen + 1 )
    {
        # Can we remove one character from source to form target?
        for ( 0 .. $targLen )
        {
            my $s = $source;
            substr($s, $_, 1, '');
            return true if $s eq $target;
        }
    }
    else
    {
        return false;
    }
}

sub runTest
{
    use Test2::V1 -ipP;

    is( task(  "ab",  "acb"),  true, "Example 1");
    is( task("1203", "1213"),  true, "Example 2");
    is( task(   "a",     ""),  true, "Example 3");
    is( task( "cab",   "ad"), false, "Example 4");
    is( task( "abc",  "abc"), false, "Example 5");

    is( task("abcd", "adc"), false, "Needs two");

    done_testing;
}
