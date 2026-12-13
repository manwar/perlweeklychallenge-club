#!perl

################################################################################
=comment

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
2. A string of digits is entered on the command-line.

=cut
#===============================================================================

use v5.38.2;       # Enables strictures
use warnings;
use Const::Fast;
use Test::More;

const my $USAGE => <<END;
Usage:
  perl $0 <num>
  perl $0

    <num>    A string of digits
END

#-------------------------------------------------------------------------------
BEGIN
#-------------------------------------------------------------------------------
{
    $| = 1;
    print "\nChallenge 403, Task #2: Balanced Number (Perl)\n\n";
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
        my $num = $ARGV[0];

        $num =~ / ^ [0-9]* $ /x
            or error( qq["$num" is not a valid input string] );

        print  qq[Input:  \$num = "$num"\n];

        my $balanced = is_balanced( $num );

        printf "Output: %s\n", $balanced ? 'true' : 'false';
    }
    else
    {
        error( "Expected 1 or 0 command-line arguments, found $argc" );
    }
}

#-------------------------------------------------------------------------------
sub is_balanced
#-------------------------------------------------------------------------------
{
    my ($num) = @_;

    $num =~ / ^ [0-9]* $ /x or die qq["$num" is not a valid input string];

    my $even_sum  = 0;
    my $odd_sum   = 0;
    my @digits    = split //, $num;
    my $dig_count = scalar @digits;

    if    ($dig_count == 1)
    {
        $even_sum = $digits[0];
    }
    elsif ($dig_count >  1)
    {
        my $max_idx = $#digits;

        if ($dig_count % 2 == 1)
        {
            $even_sum = $digits[-1];
          --$max_idx;
        }

        for (my $i = 0; $i <= $max_idx; $i += 2)
        {
            $even_sum += $digits[$i    ];
            $odd_sum  += $digits[$i + 1];
        }
    }

    return $even_sum == $odd_sum;
}

#-------------------------------------------------------------------------------
sub run_tests
#-------------------------------------------------------------------------------
{
    say 'Running the test suite';

    while (my $line = <DATA>)
    {
        chomp $line;

        my  ($test_name, $num, $expected) = split / \| /x, $line;

        for ($test_name, $num, $expected)
        {
            s/ ^ \s+   //x;
            s/   \s+ $ //x;
        }

        my $balanced = is_balanced( $num ) ? 'true' : 'false';

        is $balanced, $expected, $test_name;
    }

    done_testing;
}

#-------------------------------------------------------------------------------
sub error
#-------------------------------------------------------------------------------
{
    my ($message) = @_;

    die "ERROR: $message\n$USAGE";
}

################################################################################

__DATA__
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
