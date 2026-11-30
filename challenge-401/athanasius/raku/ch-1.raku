use v6d;

################################################################################
=begin comment

Perl Weekly Challenge 401
=========================

TASK #1
-------
*Fractional Addition Substraction*

Submitted by: Mohammad Sajid Anwar

You are given a string representing an expression of fraction addition and sub-
traction.

Write a script that returns the calculation result of given expression in string
format. If final result is an integer, change it to the format of fraction that
has a denominator 1.

Example 1

  Input: $expr = "1/2+3/2"
  Output: "2/1"

  1/2 + 3/2 => 4/2 => 2

  As specified by the rules, an integer result must be represented as a fraction
  with denominator 1, yielding "2/1".

Example 2

  Input: $expr = "-5/2-3/2"
  Output: "-4/1"

  -5/2 - 3/2 => -8/2 => -4 => "-4/1".

Example 3

  Input: $expr = "5/3-5/3"
  Output: "0/1"

  5/3 - 5/3 => 0/3
  Zero divided by any valid non-zero denominator reduces to "0/1".

Example 4

  Input: $expr = "10/10-1/10+2/5"
  Output: "13/10"

  10/10 - 1/10 + 2/5 => 9/10 + 4/10 => 13/10.
  13/10 is already irreducible, so the output is "13/10".

Example 5

  Input: $expr = "1/6+1/6+1/6"
  Output: "1/2"

  1/6 + 1/6 + 1/6 => 3/6 => 1/2

=end comment
################################################################################

#--------------------------------------#
# Copyright © 2026 PerlMonk Athanasius #
#--------------------------------------#

#===============================================================================
=begin comment

Assumptions regarding the input expression string
-------------------------------------------------
1. All numbers are in fractional form (n/d, where n and d are decimal integers
   and d is non-zero), optionally preceded by a sign ("+" or "-").
2. Numbers are separated by the infix operators "+" and "-" only.
3. Whitespace is allowed, but not required, between terms.

Interface
---------
1. If no command-line arguments are given, the test suite is run. Otherwise:
2. A non-empty string (representing the addition or subtraction of fractions)
   is entered on the command-line.

=end comment
#===============================================================================

use Test;

#-------------------------------------------------------------------------------
BEGIN
#-------------------------------------------------------------------------------
{
    "\nChallenge 401, Task #1: Fractional Addition Substraction (Raku)\n".put;
}

#===============================================================================
multi sub MAIN
(
    Str:D $expr                 #= A non-empty string representing an expression
)
#===============================================================================
{
    qq[Input:  \$expr = "$expr"].put;

    my Str $result = evaluate-expression( $expr );

    qq[Output: "$result"].put;
}

#===============================================================================
multi sub MAIN()                                  # No input: run the test suite
#===============================================================================
{
    run-tests();
}

#-------------------------------------------------------------------------------
sub evaluate-expression( Str:D $expr --> Str:D )
#-------------------------------------------------------------------------------
{
    $expr ~~ s/ ^ \s+   //;
    $expr ~~ s/   \s+ $ //;

    $expr.chars > 0 or error( 'Empty input string' );

    # Parse the input string into numbers and operators

    my Str @terms = $expr.split( / \s* <[+-]> \s* /, :v ).map: { ~$_ };

    loop (my UInt $i = 0; $i <= @terms.end - 2; ++$i)
    {
        splice @terms, $i, 3, @terms[$i + 1] ~ @terms[$i + 2]
            if @terms[$i] eq '';
    }

    # Validate the numbers as decimal fractions

    loop ($i = 0; $i <= @terms.end; $i += 2)
    {
        my Str $num = @terms[$i];

        $num ~~ m{ ^ <[+-]>? \d+ \/ (\d+) $ }
                or  error( qq[Invalid term: "$num"] );

        $0 == 0 and error( qq["$num" has a zero denominator] );
    }

    # Evaluate the expression

    my Rat $result     = EVAL  @terms.join: ' ';
    my Str $result-str = $result.nude.join: '/';

    return $result-str;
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

        my Str $result = evaluate-expression( $expr );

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
        Example 1| 1/2+3/2      | 2/1
        Example 2|-5/2-3/2      |-4/1
        Example 3| 5/3-5/3      | 0/1
        Example 4|10/10-1/10+2/5|13/10
        Example 5| 1/6+1/6+1/6  | 1/2
        END
}

################################################################################
