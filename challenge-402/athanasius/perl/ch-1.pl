#!perl

################################################################################
=comment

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

=cut
################################################################################

#--------------------------------------#
# Copyright © 2026 PerlMonk Athanasius #
#--------------------------------------#

#===============================================================================
=comment

Interface
---------
1. If no command-line arguments are given, the test suite is run. Otherwise:
2. A string representing a decimal integer >= 1 without leading zeros is entered
   on the command-line.

=cut
#===============================================================================

use v5.38.2;       # Enables strictures
use warnings;
use Const::Fast;
use Regexp::Common qw( number );
use Test::More;

const my $USAGE => <<END;
Usage:
  perl $0 <expr>
  perl $0

    <expr>    A decimal integer >= 1
END

#-------------------------------------------------------------------------------
BEGIN
#-------------------------------------------------------------------------------
{
    $| = 1;
    print "\nChallenge 402, Task #1: Letters Only Hex (Perl)\n\n";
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

        $expr =~ / ^ $RE{num}{int} $ /x
                   or error( qq["$_" is not a valid integer] );
        $expr >= 1 or error( "$_ is too small" );

        print qq[Input:  \$expr = "$expr"\n];

        my $hex = convert_to_hex( $expr );

        print qq[Output: "$hex"\n];
    }
    else
    {
        error( "Expected 1 or 0 arguments, found $argc" );
    }
}

#-------------------------------------------------------------------------------
sub convert_to_hex
#-------------------------------------------------------------------------------
{
    my ($expr) =  @_;
    my  $hex   =  sprintf '%X', $expr;
        $hex   =~ tr/01/OI/;

    return $hex =~ / ^ [A-FIO]+ $ /x ? $hex : '';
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

        my $hex = convert_to_hex( $expr );

        is $hex, $expected, $test_name;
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
Example 1|  16| IO
Example 2|  10|  A
Example 3|2748|ABC
Example 4|4098|
