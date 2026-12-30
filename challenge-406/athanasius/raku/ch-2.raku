use v6d;

################################################################################
=begin comment

Perl Weekly Challenge 406
=========================

TASK #2
-------
*Equal Score*

Submitted by: Mohammad Sajid Anwar

You are given a string of lowercase English letters.

The score of a string is the sum of the positions of its characters in the
alphabet, where 'a' = 1, 'b' = 2, …, 'z' = 26.

Write a script to find out if there exists an index i such that the given string
can be split into two non-empty substrings str[0..i] and str[(i + 1)..(n - 1)]
that have equal scores. The score of a string is the sum of the positions of its
characters in the alphabets: a=1, b=2 etc.

Example 1

  Input: $str = "aa"
  Output: true

  Split at i = 0: Left "b" = 2, Right "b" = 2

Example 2

  Input: $str = "az"
  Output: false

  Split at i = 0: Left "a" = 1, Right "z" = 26

Example 3

  Input: $str = "fcba"
  Output: true

  Split at i = 0: Left "f" = 6 (length 1), Right "cba" = 3 + 2 + 1 = 6 (length
  3)

Example 4

  Input: $str = "aaaa"
  Output: true

  Split at i = 1: Left "aa" = 1 + 1 = 2, Right "aa" = 1 + 1 = 2

Example 5

  Input: $str = "abed"
  Output: false

  i = 0: Left "a" = 1, Right "bed" = 11
  i = 1: Left "ab" = 3, Right "ed" = 9
  i = 2: Left "abe" = 8, Right "d" = 4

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
    "\nChallenge 406, Task #2: Equal Score (Raku)\n".put;
}

#===============================================================================
multi sub MAIN
(
    LcStr:D $str                        #= A string of lowercase English letters
)
#===============================================================================
{
    qq[Input:  \$str = "$str"].put;

    my Int $index = find-index( $str );

    "Output: %s%s\n".printf: $index >= 0 ?? ('true',  " (i = $index)")
                                         !! ('false', '');
}

#===============================================================================
multi sub MAIN()                                  # No input: run the test suite
#===============================================================================
{
    run-tests();
}

#-------------------------------------------------------------------------------
sub find-index( LcStr:D $str --> Int:D )
#-------------------------------------------------------------------------------
{
    my Int  $index    = -1;
    my Str  @chars    =  $str.split: '', :skip-empty;
    my UInt $subtotal =  0;
    my UInt @cum-scores;

    for @chars -> Str $char
    {
        $subtotal += $char.ord - 'a'.ord + 1;;

        @cum-scores.push: $subtotal;
    }

    my UInt $total = @cum-scores[ *-1 ];

    if $total %% 2
    {
        my UInt $target = ($total / 2).Int;

        for 0 .. @cum-scores.end -> UInt $i
        {
            if @cum-scores[ $i ] == $target
            {
                $index = $i;
                last;
            }
        }
    }

    return $index;
}

#-------------------------------------------------------------------------------
sub run-tests()
#-------------------------------------------------------------------------------
{
    'Running the test suite'.put;

    for test-data.lines -> Str $line
    {
        my Str ($test-name, $str, $exp-can-split, $exp-idx) = $line.split: '|';

        for     $test-name, $str, $exp-can-split, $exp-idx
        {
            s/ ^ \s+   //;
            s/   \s+ $ //;
        }

        my Int $index     = find-index( $str );
        my Str $can-split = $index >= 0 ?? 'true' !! 'false';

        is $can-split, $exp-can-split, "$test-name: can split";
        is $index,     $exp-idx,       "$test-name: index" if $index >= 0;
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
        Example 1|aa  |true |0
        Example 2|az  |false|
        Example 3|fcba|true |0
        Example 4|aaaa|true |1
        Example 5|abed|false|
        END
}

################################################################################
