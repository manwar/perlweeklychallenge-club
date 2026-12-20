#!perl

################################################################################
=comment

Perl Weekly Challenge 404
=========================

TASK #2
-------
*Total Distance*

Submitted by: Mohammad Sajid Anwar

You are given a string of lowercase English letters.

Write a script to compute the total distance a single pointer travels from index
0 to type each character sequentially. At each step, the move cost is the abso-
lute difference between the current position and the next character's position,
assuming the keyboard layout 'qwertyuiopasdfghjklzxcvbnm'.

Example 1

  Input: $str = "top"
  Output: 9

  't' (index 4) = | 0 - 4 | = 4
  'o' (index 8) = | 4 - 8 | = 4
  'p' (index 9) = | 9 - 8 | = 1
  Total distance = 4 + 5 + 1 = 9

Example 2

  Input: $str = "reed"
  Output: 14

  'r' (index 3)  = | 0 - 3  | = 3
  'e' (index 2)  = | 3 - 2  | = 1
  'e' (index 2)  = | 2 - 2  | = 0
  'd' (index 12) = | 2 - 12 | = 10
  Total distance = 3 + 1 + 0 + 10 = 14

Example 3

  Input: $str = "zap"
  Output: 29

  'z' (index 19) = | 0 - 19| = 19
  'a' (index 10) = |19 - 10| = 9
  'p' (index 9)  = |10 - 9 | = 1
  Total distance = 19 + 9 + 1 = 29

Example 4

  Input: $str = "qqq"
  Output: 0

  'q' (index 0). Each 'q' in "qqq" is already at index 0, giving costs |0 - 0| =
  0 for each step.
  Total distance = 0 + 0 + 0 = 0

Example 5

  Input: $str = "wer"
  Output: 3

  'w' (index 1) = |0 - 1| = 1
  'e' (index 2) = |1 - 2| = 1
  'r' (index 3) = |2 - 3| = 1
  Total distance = 1 + 1 + 1 = 3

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
2. A string of lowercase English letters is entered on the command-line.

=cut
#===============================================================================

use v5.38.2;       # Enables strictures
use warnings;
use Const::Fast;
use Test::More;

use constant KEYBOARD => 'qwertyuiopasdfghjklzxcvbnm';

const my $USAGE => <<END;
Usage:
  perl $0 <str>
  perl $0

    <str>    A string of lowercase English letters
END

my %CHAR2POS;

#-------------------------------------------------------------------------------
BEGIN
#-------------------------------------------------------------------------------
{
    $| = 1;
    print "\nChallenge 404, Task #2: Total Distance (Perl)\n\n";

    my $idx = 0;

    for my $char (split //, KEYBOARD)
    {
        $CHAR2POS{ $char } = $idx++;
    }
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
        my $str =  $ARGV[0];
           $str =~ / ^ [a-z]* $ /x
                   or error( qq["$str" is not a valid input string] );

        print qq[Input:  \$str = "$str"\n];

        my $distance = find_total_distance( $str );

        print "Output: $distance\n";
    }
    else
    {
        error( "Expected 1 or 0 command-line arguments, found $argc" );
    }
}

#-------------------------------------------------------------------------------
sub find_total_distance
#-------------------------------------------------------------------------------
{
    my ($str) =  @_;
        $str  =~ / ^ [a-z]* $ /x
                 or die qq["$str" is not a valid input string, stopped];

    my  $distance = 0;
    my  $curr_pos = 0;

    for my $char (split //, $str)
    {
        my $new_pos = $CHAR2POS{ $char };
        $distance  += abs( $new_pos - $curr_pos );
        $curr_pos   = $new_pos;
    }

    return $distance;
}

#-------------------------------------------------------------------------------
sub run_tests
#-------------------------------------------------------------------------------
{
    say 'Running the test suite';

    while (my $line = <DATA>)
    {
        chomp $line;

        my  ($test_name, $str, $expected) = split / \| /x, $line;

        for ($test_name, $str, $expected)
        {
            s/ ^ \s+   //x;
            s/   \s+ $ //x;
        }

        my $distance = find_total_distance( $str );

        is $distance, $expected, $test_name;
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
Example 1|top | 9
Example 2|reed|14
Example 3|zap |29
Example 4|qqq | 0
Example 5|wer | 3
