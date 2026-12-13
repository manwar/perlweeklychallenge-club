use v6d;

################################################################################
=begin comment

Perl Weekly Challenge 403
=========================

TASK #1
-------
*Odd Letters*

Submitted by: Mohammad Sajid Anwar

You are given a positive integer.

Write a script to convert each digit in the given integer into its equivalent
lowercase English word ('zero' to 'nine') and return count of letters that
appear odd number of times.

Example 1

  Input: $int = 5
  Output: 4

  Word: "five"
  Each letter (f,i,v,e) appears once, 4 odds.

Example 2

  Input: $int = 33
  Output: 0

  Word: "threethree"
  t,t,r: 2 times
  e: 4 times

  None odd times.

Example 3

  Input: $int = 12
  Output: 4

  Word: "onetwo"
  o: 2 times
  n,e,t,w: 1 time

  4 odds.

Example 4

  Input: $int = 204
  Output: 7

  Word: "twozerofour"

  o: 3 times
  r: 2 times
  t,w,z,e,f,u: 1 time

Example 5

  Input: $int = 123
  Output: 5

  Word: "onetwothree"

  o,t: 2 times
  e: 3 times
  n,w,h,r: 1 time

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
2. A positive (i.e., non-negative) integer is entered on the command-line.

=end comment
#===============================================================================

use Test;

my constant @DIGITS = Array[Str].new:
                      < zero one two three four five six seven eight nine >;

#-------------------------------------------------------------------------------
BEGIN
#-------------------------------------------------------------------------------
{
    "\nChallenge 403, Task #1: Odd Letters (Raku)\n".put;
}

#===============================================================================
multi sub MAIN
(
    UInt:D $int                      #= A positive integer
)
#===============================================================================
{
    "Input:  \$int = { +$int }".put;

    my UInt $odd-count = count-odd-letters( +$int );

    "Output: $odd-count".put;
}

#===============================================================================
multi sub MAIN()                                  # No input: run the test suite
#===============================================================================
{
    run-tests();
}

#-------------------------------------------------------------------------------
sub count-odd-letters( UInt:D $int --> UInt:D )
#-------------------------------------------------------------------------------
{
    my UInt $odd-count = 0;
    my UInt %char-counts;

    for $int.split( '', :skip-empty ).map( { .Int } ) -> UInt $digit
    {
        my Str $name = @DIGITS[$digit];

        ++%char-counts{ $_ } for $name.split: '', :skip-empty;
    }

    for %char-counts.keys -> Str $char
    {
        ++$odd-count if %char-counts{ $char } % 2 == 1;
    }

    return $odd-count;
}

#-------------------------------------------------------------------------------
sub run-tests()
#-------------------------------------------------------------------------------
{
    'Running the test suite'.put;

    for test-data.lines -> Str $line
    {
        my Str ($test-name, $int, $expected) = $line.split: '|';

        for     $test-name, $int, $expected
        {
            s/ ^ \s+   //;
            s/   \s+ $ //;
        }

        my UInt $odd-count = count-odd-letters( $int.Int );

        is $odd-count, $expected, $test-name;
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
        Example 1|  5|4
        Example 2| 33|0
        Example 3| 12|4
        Example 4|204|7
        Example 5|123|5
        END
}

################################################################################
