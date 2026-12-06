use v6d;

################################################################################
=begin comment

Perl Weekly Challenge 402
=========================

TASK #1
-------
*Letters Only Hex*

Submitted by: Mohammad Sajid Anwar

You are given a string representing a decimal integer >= 1 without leading
zeros.

Write a script to convert the given string into its uppercase hexadecimal repre-
sentation. Replace every digit '0' with the letter 'O', also replace every digit
'1' with the letter 'I'. The resulting string should only contain characters:
'A', 'B', 'C', 'D', 'E', 'F', 'I', and 'O'.

Example 1

  Input: $expr = "16"
  Output: "IO"

Example 2

  Input: $expr = "10"
  Output: "A"

Example 3

  Input: $expr = "2748"
  Output: "ABC"

Example 4

  Input: $expr = "4098"
  Output: ""

  Hex equivalent: 1002 => IOO2
  Mostly valid characters (1, 0, 0), but fails because of a single '2'.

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
2. A decimal integer >= 1 is entered on the command-line.

=end comment
#===============================================================================

use Test;

#-------------------------------------------------------------------------------
BEGIN
#-------------------------------------------------------------------------------
{
    "\nChallenge 402, Task #1: Letters Only Hex (Raku)\n".put;
}

#===============================================================================
multi sub MAIN
(
    UInt:D $expr where * >= 1             #= A decimal integer >= 1
)
#===============================================================================
{
    qq[Input:  \$expr = "$expr"].put;

    my Str $result = convert-to-hex( $expr );

    qq[Output: "$result"].put;
}

#===============================================================================
multi sub MAIN()                                  # No input: run the test suite
#===============================================================================
{
    run-tests();
}

#-------------------------------------------------------------------------------
sub convert-to-hex( UInt:D $expr where * > 0 --> Str:D )
#-------------------------------------------------------------------------------
{
    my Str $hex = $expr.base( 16 );

    $hex ~~ tr/01/OI/;

    return $hex ~~ / ^ <[ A..F I O ]>+ $ / ?? $hex !! '';
}

#-------------------------------------------------------------------------------
sub run-tests()
#-------------------------------------------------------------------------------
{
    'Running the test suite'.put;

    for test-data.lines -> Str $line
    {
        my Str ($test-name, $expr, $expected) = $line.split: '|';

        for     $test-name, $expr, $expected
        {
            s/ ^ \s+   //;
            s/   \s+ $ //;
        }

        my Str $result = convert-to-hex( $expr.Int );

        is $result, $expected, $test-name;
    }

    done-testing;
}

#-------------------------------------------------------------------------------
sub error( Str:D $message )
#-------------------------------------------------------------------------------
{
    "ERROR:  $message".put;

    USAGE();

    exit 0;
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
        Example 1|  16| IO
        Example 2|  10|  A
        Example 3|2748|ABC
        Example 4|4098|
        END
}

################################################################################
