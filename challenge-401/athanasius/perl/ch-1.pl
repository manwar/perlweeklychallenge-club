#!perl

################################################################################
=comment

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

=cut
################################################################################

#--------------------------------------#
# Copyright © 2026 PerlMonk Athanasius #
#--------------------------------------#

#===============================================================================
=comment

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

=cut
#===============================================================================

use v5.38.2;       # Enables strictures
use warnings;
use bigrat;
use Const::Fast;
use Test::More;

const my $USAGE => <<END;
Usage:
  perl $0 <expr>
  perl $0

    <expr>    A non-empty string representing an expression
END

#-------------------------------------------------------------------------------
BEGIN
#-------------------------------------------------------------------------------
{
    $| = 1;
    print "\nChallenge 401, Task #1: Fractional Addition Substraction " .
          "(Perl)\n\n";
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
        my $expr = $ARGV[0];

        print qq[Input:  \$expr = "$expr"\n];

        my $result = evaluate_expression( $expr );

        print qq[Output: "$result"\n];
    }
    else
    {
        error( "Expected 1 or 0 arguments, found $argc" );
    }
}

#-------------------------------------------------------------------------------
sub evaluate_expression
#-------------------------------------------------------------------------------
{
    my ($expr) =  @_;
        $expr  =~ s/ ^ \s+   //x;
        $expr  =~ s/   \s+ $ //x;

    length $expr > 0 or error( 'Empty input string' );

    # Parse the input string into numbers and operators

    my @terms = split / \s* ([+-]) \s* /x, $expr;

    for (my $i = 0; $i <= $#terms - 2; ++$i)
    {
        splice @terms, $i, 3, $terms[$i + 1] . $terms[$i + 2]
            if $terms[$i] eq '';
    }

    # Validate the numbers as decimal fractions

    for (my $i = 0; $i <= $#terms; $i += 2)
    {
        my $num = $terms[$i];

        $num =~ m{ ^ [+-]? \d+ \/ (\d+) $ }x
                or  error( qq[Invalid term: "$num"] );

        $1 == 0 and error( qq["$num" has a zero denominator] );
    }

    # Evaluate the expression (using Math::BigRat)

    my $result  = eval join ' ', @terms;
       $result .= '/1' unless $result =~ m{ \/ }x;

    return $result;
}

#-------------------------------------------------------------------------------
sub run_tests
#-------------------------------------------------------------------------------
{
    print "Running the test suite\n";

    while (my $line = <DATA>)
    {
        chomp $line;

        my  ($test_name, $expr, $expected) = split / \| /x, $line;

        for ($test_name, $expr, $expected)
        {
            s/ ^ \s+   //x;
            s/   \s+ $ //x;
        }

        my $result = evaluate_expression( $expr );

        is $result, $expected, $test_name;
    }

    done_testing;
}

#-------------------------------------------------------------------------------
sub error
#-------------------------------------------------------------------------------
{
    my ($message) = @_;

    die "ERROR:  $message\n$USAGE";
}

################################################################################

__DATA__
Example 1| 1/2+3/2      | 2/1
Example 2|-5/2-3/2      |-4/1
Example 3| 5/3-5/3      | 0/1
Example 4|10/10-1/10+2/5|13/10
Example 5| 1/6+1/6+1/6  | 1/2
