#!perl

################################################################################
=comment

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

const my $USAGE => <<END;
Usage:
  perl $0 <str>
  perl $0

    <str>    A string of lowercase English letters
END

#-------------------------------------------------------------------------------
BEGIN
#-------------------------------------------------------------------------------
{
    $| = 1;
    print "\nChallenge 406, Task #2: Equal Score (Perl)\n\n";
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

        my $index = find_index( $str );

        printf "Output: %s%s\n", $index >= 0 ? ('true', " (i = $index)")
                                             : ('false', '');
    }
    else
    {
        error( "Expected 1 or 0 command-line arguments, found $argc" );
    }
}

#-------------------------------------------------------------------------------
sub find_index
#-------------------------------------------------------------------------------
{
    my ($str)     =  @_;
        $str      =~ / ^ [a-z]* $ /x
                     or die qq["$str" is not a valid input string, stopped];
    my  $index    = -1;
    my  @chars    =  split //, $str;
    my  $subtotal =  0;
    my  @cum_scores;

    for my $char (@chars)
    {
        $subtotal += ord( $char ) - ord( 'a' ) + 1;;

        push @cum_scores, $subtotal;
    }

    my $total = $cum_scores[ -1 ];

    if ($total % 2 == 0)
    {
        my $target = $total / 2;

        for my $i (0 .. $#cum_scores)
        {
            if ($cum_scores[ $i ] == $target)
            {
                $index = $i;
                last;
            }
        }
    }

    return $index;
}

#-------------------------------------------------------------------------------
sub run_tests
#-------------------------------------------------------------------------------
{
    say 'Running the test suite';

    while (my $line = <DATA>)
    {
        chomp $line;

        my  ($test_name, $str, $exp_can_split, $exp_idx) = split / \| /x, $line;

        for ($test_name, $str, $exp_can_split, $exp_idx)
        {
            s/ ^ \s+   //x;
            s/   \s+ $ //x;
        }

        my $index     = find_index( $str );
        my $can_split = $index >= 0 ? 'true' : 'false';

        is $can_split, $exp_can_split, "$test_name: can split";
        is $index,     $exp_idx,       "$test_name: index" if $index >= 0;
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
Example 1|aa  |true |0
Example 2|az  |false|
Example 3|fcba|true |0
Example 4|aaaa|true |1
Example 5|abed|false|
