use v6d;

################################################################################
=begin comment

Perl Weekly Challenge 403
=========================

TASK #2
-------
*Balanced Number*

Submitted by: Mohammad Sajid Anwar

You are given a string containing only digits.

Write a script to find out if the given number is balanced. A string of digits
is balanced if the sum of the digits at even indices is equal to the sum of
digits at odd indices.

Example 1

  Input: $num = "11"
  Output: true

  Odd: 1
  Even: 1

Example 2

  Input: $num = "4202"
  Output: true

  Odd:  4,0 => 4 + 0 => 4
  Even: 2,2 => 2 + 2 => 4

Example 3

  Input: $num = "25"
  Output: false

Example 4

  Input: $num = "937186"
  Output: false

  Odd: 9,7,8 => 9 + 7 + 8 => 24
  Even: 3,1,6 => 3 + 1 + 6 => 10

Example 5

  Input: $num = "998877"
  Output: true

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
2. A string of digits is entered on the command-line.

=end comment
#===============================================================================

use Test;

subset DigitStr of Str  where / ^ <[ 0..9 ]>* $ /;

#-------------------------------------------------------------------------------
BEGIN
#-------------------------------------------------------------------------------
{
    "\nChallenge 403, Task #2: Balanced Number (Raku)\n".put;
}

#===============================================================================
multi sub MAIN
(
    DigitStr:D $num                    #= A string of digits
)
#===============================================================================
{
    qq[Input:  \$num = "$num"].put;

    my Bool $balanced = is-balanced( $num );

    "Output: %s\n".printf: $balanced ?? 'true' !! 'false';
}

#===============================================================================
multi sub MAIN()                                  # No input: run the test suite
#===============================================================================
{
    run-tests();
}

#-------------------------------------------------------------------------------
sub is-balanced( DigitStr:D $num --> Bool:D )
#-------------------------------------------------------------------------------
{
    my UInt $even-sum  = 0;
    my UInt $odd-sum   = 0;
    my UInt @digits    = $num.split( '', :skip-empty ).map: { .Int };
    my UInt $dig-count = @digits.elems;

    if    $dig-count == 1
    {
        $even-sum = @digits[0];
    }
    elsif $dig-count >  1
    {
        my UInt $max-idx = @digits.end;

        if $dig-count % 2 == 1
        {
            $even-sum = @digits[*-1];
          --$max-idx;
        }

        loop (my $i = 0; $i <= $max-idx; $i += 2)
        {
            $even-sum += @digits[$i    ];
            $odd-sum  += @digits[$i + 1];
        }
    }

    return $even-sum == $odd-sum;
}

#-------------------------------------------------------------------------------
sub run-tests()
#-------------------------------------------------------------------------------
{
    'Running the test suite'.put;

    for test-data.lines -> Str $line
    {
        my Str ($test-name, $num, $expected) = $line.split: '|';

        for     $test-name, $num, $expected
        {
            s/ ^ \s+   //;
            s/   \s+ $ //;
        }

        my Str $balanced = is-balanced( $num ) ?? 'true' !! 'false';

        is $balanced, $expected, $test-name;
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
        Example 1  |11    |true
        Example 2  |4202  |true
        Example 3  |25    |false
        Example 4  |937186|false
        Example 5  |998877|true
        Empty      |      |true
        One (0)    |0     |true
        One (non-0)|1     |false
        Ragged 1   |132   |true
        Ragged 2   |133   |false
        Ragged 3   |35211 |true
        END
}

################################################################################
