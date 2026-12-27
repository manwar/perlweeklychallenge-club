use v6d;

################################################################################
=begin comment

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

=end comment
################################################################################

#--------------------------------------#
# Copyright © 2026 PerlMonk Athanasius #
#--------------------------------------#

#===============================================================================
=begin comment

Interface
---------
1. If no command-line arguments are given, the test suite is run. Otherwise:
2. 

=end comment
#===============================================================================

use Test;

subset LcStr of Str where / ^ <[ a .. z ]>* $ /;

#-------------------------------------------------------------------------------
BEGIN
#-------------------------------------------------------------------------------
{
    "\nChallenge 405, Task #2: Substring Counter (Raku)\n".put;
}

#===============================================================================
multi sub MAIN
(
    LcStr:D $str                        #= A string of lowercase English letters
)
#===============================================================================
{
    qq[Input:  \$str = "$str"].put;

    my UInt $substrings = count-substrings( $str );

    "Output: $substrings".put;
}

#===============================================================================
multi sub MAIN()                                  # No input: run the test suite
#===============================================================================
{
    run-tests();
}

#-------------------------------------------------------------------------------
sub count-substrings( LcStr:D $str --> UInt:D )
#-------------------------------------------------------------------------------
{
    my UInt  $substrs = 0;
    my Match @matches = $str ~~ m:g/ ( (.) $0* ) /;

    for @matches -> Match $match
    {
        my UInt $len = (~$match).chars;

        $substrs += (($len * ($len + 1)) / 2).Int;           # Triangular number
    }

    return $substrs;
}

#-------------------------------------------------------------------------------
sub run-tests()
#-------------------------------------------------------------------------------
{
    'Running the test suite'.put;

    for test-data.lines -> Str $line
    {
        my Str ($test-name, $str, $expected) = $line.split: '|';

        for     $test-name, $str, $expected
        {
            s/ ^ \s+   //;
            s/   \s+ $ //;
        }

        my UInt $substrings = count-substrings( $str );

        is $substrings, $expected.Int, $test-name;
    }

    done-testing;
}

#-------------------------------------------------------------------------------
sub USAGE()
#-------------------------------------------------------------------------------
{
    my Str $usage = $*USAGE;

    $usage ~~ s:g/ ($*PROGRAM-NAME) /raku $0/;

    $usage.put;
}

#-------------------------------------------------------------------------------
sub test-data( --> Str:D )
#-------------------------------------------------------------------------------
{
    return q:to/END/;
        Example 1|zzzz   |10
        Example 2|abcd   | 4
        Example 3|xxyyxx | 9
        Example 4|bbbabbb|13
        Example 5|m      | 1
        END
}

################################################################################
