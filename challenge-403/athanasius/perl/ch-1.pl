#!perl

################################################################################
=comment

Perl Weekly Challenge 403
=========================

TASK #1
-------
*Odd Letters*

Submitted by: Mohammad Sajid Anwar

You are given a positive integer.

Write a script to convert each digit in the given integer into its equivalent
lowercase English word ('zero' to 'nine') and return count of letters that
appear odd number of times.

Example 1

  Input: $int = 5
  Output: 4

  Word: "five"
  Each letter (f,i,v,e) appears once, 4 odds.

Example 2

  Input: $int = 33
  Output: 0

  Word: "threethree"
  t,t,r: 2 times
  e: 4 times

  None odd times.

Example 3

  Input: $int = 12
  Output: 4

  Word: "onetwo"
  o: 2 times
  n,e,t,w: 1 time

  4 odds.

Example 4

  Input: $int = 204
  Output: 7

  Word: "twozerofour"

  o: 3 times
  r: 2 times
  t,w,z,e,f,u: 1 time

Example 5

  Input: $int = 123
  Output: 5

  Word: "onetwothree"

  o,t: 2 times
  e: 3 times
  n,w,h,r: 1 time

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
2. A positive (i.e., non-negative) integer is entered on the command-line.

=cut
#===============================================================================

use v5.38.2;        # Enables strictures
use warnings;
use Const::Fast;
use Regexp::Common  qw( number );
use Test::More;

const my @DIGITS => qw( zero one two three four five six seven eight nine );
const my $USAGE  => <<END;
Usage:
  perl $0 <expr>
  perl $0

    <expr>    A positive integer
END

#-------------------------------------------------------------------------------
BEGIN
#-------------------------------------------------------------------------------
{
    $| = 1;
    print "\nChallenge 403, Task #1: Odd Letters (Perl)\n\n";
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
        my $int = $ARGV[0];

        $int =~ / ^ $RE{num}{int} $ /x
                  or error( qq["$_" is not a valid integer] );
        $int >= 0 or error( "$_ is too small" );
        $int += 0;      # Normalise

        print "Input:  \$int = $int\n";

        my $odd_count = count_odd_letters( $int );

        print "Output: $odd_count\n";
    }
    else
    {
        error( "Expected 1 or 0 arguments, found $argc" );
    }
}

#-------------------------------------------------------------------------------
sub count_odd_letters
#-------------------------------------------------------------------------------
{
    my ($int)      = @_;
    my  $odd_count = 0;
    my  %char_counts;

    for my $digit (split //, $int)
    {
        my $name = $DIGITS[$digit];

        ++$char_counts{ $_ } for split //, $name;
    }

    for my $char (keys %char_counts)
    {
        ++$odd_count if $char_counts{ $char } % 2 == 1;
    }

    return $odd_count;
}

#-------------------------------------------------------------------------------
sub run_tests
#-------------------------------------------------------------------------------
{
    print "Running the test suite\n";

    while (my $line = <DATA>)
    {
        chomp $line;

        my  ($test_name, $int, $expected) = split / \| /x, $line;

        for ($test_name, $int, $expected)
        {
            s/ ^ \s+   //x;
            s/   \s+ $ //x;
        }

        my $odd_count = count_odd_letters( $int );

        is $odd_count, $expected, $test_name;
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
Example 1|  5|4
Example 2| 33|0
Example 3| 12|4
Example 4|204|7
Example 5|123|5
