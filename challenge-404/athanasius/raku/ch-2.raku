use v6d;

################################################################################
=begin comment

Perl Weekly Challenge 404
=========================

TASK #2
-------
*Total Distance*

Submitted by: Mohammad Sajid Anwar

You are given a string of lowercase English letters.

Write a script to compute the total distance a single pointer travels from index
0 to type each character sequentially. At each step, the move cost is the abso-
lute difference between the current position and the next character's position,
assuming the keyboard layout 'qwertyuiopasdfghjklzxcvbnm'.

Example 1

  Input: $str = "top"
  Output: 9

  't' (index 4) = | 0 - 4 | = 4
  'o' (index 8) = | 4 - 8 | = 4
  'p' (index 9) = | 9 - 8 | = 1
  Total distance = 4 + 5 + 1 = 9

Example 2

  Input: $str = "reed"
  Output: 14

  'r' (index 3)  = | 0 - 3  | = 3
  'e' (index 2)  = | 3 - 2  | = 1
  'e' (index 2)  = | 2 - 2  | = 0
  'd' (index 12) = | 2 - 12 | = 10
  Total distance = 3 + 1 + 0 + 10 = 14

Example 3

  Input: $str = "zap"
  Output: 29

  'z' (index 19) = | 0 - 19| = 19
  'a' (index 10) = |19 - 10| = 9
  'p' (index 9)  = |10 - 9 | = 1
  Total distance = 19 + 9 + 1 = 29

Example 4

  Input: $str = "qqq"
  Output: 0

  'q' (index 0). Each 'q' in "qqq" is already at index 0, giving costs |0 - 0| =
  0 for each step.
  Total distance = 0 + 0 + 0 = 0

Example 5

  Input: $str = "wer"
  Output: 3

  'w' (index 1) = |0 - 1| = 1
  'e' (index 2) = |1 - 2| = 1
  'r' (index 3) = |2 - 3| = 1
  Total distance = 1 + 1 + 1 = 3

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
2. A string of lowercase English letters is entered on the command-line.

=end comment
#===============================================================================

use Test;

subset LcStr of Str where / ^ <[ a .. z ]>* $ /;

my Str constant $KEYBOARD = 'qwertyuiopasdfghjklzxcvbnm';

my UInt %CHAR2POS{Str};

#-------------------------------------------------------------------------------
BEGIN
#-------------------------------------------------------------------------------
{
    "\nChallenge 404, Task #2: Total Distance (Raku)\n".put;

    my UInt $idx = 0;

    for $KEYBOARD.split: '', :skip-empty -> Str $char
    {
        %CHAR2POS{ $char } = $idx++;
    }
}

#===============================================================================
multi sub MAIN
(
    LcStr:D $str                        #= A string of lowercase English letters
)
#===============================================================================
{
    qq[Input:  \$str = "$str"].put;

    my UInt $distance = find-total-distance( $str );

    "Output: $distance".put;
}

#===============================================================================
multi sub MAIN()                                  # No input: run the test suite
#===============================================================================
{
    run-tests();
}

#-------------------------------------------------------------------------------
sub find-total-distance( LcStr:D $str --> UInt:D )
#-------------------------------------------------------------------------------
{
    my UInt $distance = 0;
    my UInt $curr-pos = 0;

    for $str.split: '', :skip-empty -> Str $char
    {
        my UInt $new-pos = %CHAR2POS{ $char };

        $distance += ($new-pos - $curr-pos).abs;
        $curr-pos  =  $new-pos;
    }

    return $distance;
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

        my UInt $distance = find-total-distance( $str );

        is $distance, $expected.Int, $test-name;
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
        Example 1|top | 9
        Example 2|reed|14
        Example 3|zap |29
        Example 4|qqq | 0
        Example 5|wer | 3
        END
}

################################################################################
