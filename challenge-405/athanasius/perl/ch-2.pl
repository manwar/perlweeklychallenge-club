#!perl

################################################################################
=comment

Perl Weekly Challenge 405
=========================

TASK #2
-------
*Substring Counter*

Submitted by: Mohammad Sajid Anwar

You are given a string of lowercase English letters.

Write a script to find the total count of contiguous non-empty substrings whose
characters are all identical. Each positional occurrence of a uniform substring
is counted separately by summing over every consecutive run of matching
characters.

Example 1

  Input: $str = "zzzz"
  Output: 10

  Substrings ("z" × 4, "zz" × 3, "zzz" × 2, "zzzz" × 1) => 10.

Example 2

  Input: $str = "abcd"
  Output: 4

  Substrings ("a", "b", "c", "d") have one distinct letter => 4.

Example 3

  Input: $str = "xxyyxx"
  Output: 9

  Substrings ("xx", "yy", "xx") have lengths 2, 2, and 2.
  Each contributes (2 x 3)/2 = 3 substrings => 3 + 3 + 3 = 9.

Example 4

  Input: $str = "bbbabbb"
  Output: 13

  "bbb" (3 -> 6 substrings)
  "a" (1 -> 1 substring)
  "bbb" (3 -> 6 substrings)
  6 + 1 + 6 = 13

Example 5

  Input: $str = "m"
  Output: 1

=cut
################################################################################

#--------------------------------------#
# Copyright © 2026 PerlMonk Athanasius #
#--------------------------------------#

#===============================================================================
=comment

Interface
---------
1. If no command-line arguments are given, the test suite is run. Otherwise:
2. A string of lowercase English letters is entered on the command-line.

=cut
#===============================================================================

use v5.38.2;       # Enables strictures
use warnings;
use Const::Fast;
use Test::More;

const my $USAGE => <<END;
Usage:
  perl $0 <str>
  perl $0

    <str>    A string of lowercase English letters
END

#-------------------------------------------------------------------------------
BEGIN
#-------------------------------------------------------------------------------
{
    $| = 1;
    print "\nChallenge 405, Task #2: Substring Counter (Perl)\n\n";
}

#===============================================================================
MAIN:
#===============================================================================
{
    my $argc = scalar @ARGV;

    if    ($argc == 0)
    {
        run_tests();
    }
    elsif ($argc == 1)
    {
        my $str =  $ARGV[0];
           $str =~ / ^ [a-z]* $ /x
                   or error( qq["$str" is not a valid input string] );

        print qq[Input:  \$str = "$str"\n];

        my $substrings = count_substrings( $str );

        print "Output: $substrings\n";
    }
    else
    {
        error( "Expected 1 or 0 command-line arguments, found $argc" );
    }
}

#-------------------------------------------------------------------------------
sub count_substrings
#-------------------------------------------------------------------------------
{
    my ($str) =  @_;
        $str  =~ / ^ [a-z]* $ /x
                 or die qq["$str" is not a valid input string, stopped];

    my  $substrs = 0;

    while ($str =~ / ( (.) \2* ) /gx)
    {
        my $len   = length $1;
        $substrs += ($len * ($len + 1)) / 2;                 # Triangular number
    }

    return $substrs;
}

#-------------------------------------------------------------------------------
sub run_tests
#-------------------------------------------------------------------------------
{
    say 'Running the test suite';

    while (my $line = <DATA>)
    {
        chomp $line;

        my  ($test_name, $str, $expected) = split / \| /x, $line;

        for ($test_name, $str, $expected)
        {
            s/ ^ \s+   //x;
            s/   \s+ $ //x;
        }

        my $substrings = count_substrings( $str );

        is $substrings, $expected, $test_name;
    }

    done_testing;
}

#-------------------------------------------------------------------------------
sub error
#-------------------------------------------------------------------------------
{
    my ($message) = @_;

    die "ERROR: $message\n$USAGE";
}

################################################################################

__DATA__
Example 1|zzzz   |10
Example 2|abcd   | 4
Example 3|xxyyxx | 9
Example 4|bbbabbb|13
Example 5|m      | 1
