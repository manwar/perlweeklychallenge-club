use v6d;

################################################################################
=begin comment

Perl Weekly Challenge 404
=========================

TASK #1
-------
*Vowel Extractor*

Submitted by: Mohammad Sajid Anwar

You are given a string of lowercase English letters.

Write a script to filter out every vowel (a, e, i, o, u) while preserving the
relative order of all remaining characters and return the resulting string, or
an empty string if no non-vowel characters remain.

Example 1

  Input: $str = "algorithm"
  Output: "lgrthm"

  The vowels 'a' and 'o' are removed, leaving 'l', 'g', 'r', 't', 'h', 'm' in
  order.

Example 2

  Input: $str = "uoiea"
  Output: ""

  Every character in the input is one of the five vowels, so all characters are
  dropped.

Example 3

  Input: $str = "rhythms"
  Output: "rhythms"

Example 4

  Input: $str = "baaabaa"
  Output: "bb"

Example 5

  Input: $str = "z"
  Output: "z"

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
    "\nChallenge 404, Task #1: Vowel Extractor (Raku)\n".put;
}

#===============================================================================
multi sub MAIN
(
    LcStr:D $str                        #= A string of lowercase English letters
)
#===============================================================================
{
    qq[Input:  \$str = "$str"].put;

    my LcStr $filtered = extract-vowels( $str );

    qq[Output: "$filtered"].put;
}

#===============================================================================
multi sub MAIN()                                  # No input: run the test suite
#===============================================================================
{
    run-tests();
}

#-------------------------------------------------------------------------------
sub extract-vowels( LcStr:D $str --> LcStr:D )
#-------------------------------------------------------------------------------
{
    return TR:d/aeiou// with $str;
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

        my LcStr $filtered = extract-vowels( $str );

        is $filtered, $expected, $test-name;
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
        Example 1|algorithm|lgrthm
        Example 2|uoiea    |
        Example 3|rhythms  |rhythms
        Example 4|baaabaa  |bb
        Example 5|z        |z
        END
}

################################################################################
