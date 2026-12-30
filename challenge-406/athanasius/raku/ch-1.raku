use v6d;

################################################################################
=begin comment

Perl Weekly Challenge 406
=========================

TASK #1
-------
*Abbreviation Magic*

Submitted by: Mohammad Sajid Anwar

You are given a string of lowercase English letters.

Write a script to create abbreviation of the given string using the expression:
first_char + str(length - 2) + last_char when the string size is > 2 otherwise
 keep it as is.

Example 1

  Input: $str = "dig"
  Output: "d1g"

Example 2

  Input: $str = "internationalization"
  Output: "i18n"

Example 3

  Input: $str = "weekly"
  Output: "w4y"

Example 4

  Input: $str = "perl"
  Output: "p2l"

Example 5

  Input: $str = "challenge"
  Output: "c7e"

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

#-------------------------------------------------------------------------------
BEGIN
#-------------------------------------------------------------------------------
{
    "\nChallenge 406, Task #1: Abbreviation Magic (Raku)\n".put;
}

#===============================================================================
multi sub MAIN
(
    LcStr:D $str                        #= A string of lowercase English letters
)
#===============================================================================
{
    qq[Input:  \$str = "$str"].put;

    my Str $abbreviation = abbreviate( $str );

    qq[Output: "$abbreviation"].put;
}

#===============================================================================
multi sub MAIN()                                  # No input: run the test suite
#===============================================================================
{
    run-tests();
}

#-------------------------------------------------------------------------------
sub abbreviate( LcStr:D $str --> Str:D )
#-------------------------------------------------------------------------------
{
    my UInt $len = $str.chars;

    return  $len > 2 ?? $str.substr( 0, 1 ) ~ ($len - 2) ~ $str.substr( *-1, 1 )
                     !! $str;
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

        my Str $abbreviation = abbreviate( $str );

        is $abbreviation, $expected, $test-name;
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
        Example 1|dig                 |d1g
        Example 2|internationalization|i18n
        Example 3|weekly              |w4y
        Example 4|perl                |p2l
        Example 5|challenge           |c7e
        Empty    |                    |
        One char |t                   |t
        Two chars|pq                  |pq
        END
}

################################################################################
