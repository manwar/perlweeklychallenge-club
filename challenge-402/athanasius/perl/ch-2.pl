#!perl

################################################################################
=comment

Perl Weekly Challenge 402
=========================

TASK #2
-------
*Circular String Rotations*

Submitted by: Mohammad Sajid Anwar

You are given a string containing lowercase English letters and directions array
in the form [direction, amount]. The direction 0 is left shift and direction 1
is right shift.

Write a script to apply the sequence of left and right rotations to the given
string and return the final string.

Example 1

  Input: $str = "hello"
         @directions = ([1, 3], [0, 3])
  Output: "hello"

  Operation 1: [1,3]
  Right 1: "ohell"
  Right 2: "lohel"
  Right 3: "llohe"

  Operation 2: [0, 3]
  Left 1: "lohel"
  Left 2: "ohell"
  Left 3: "hello"

Example 2

  Input: $str = "abcd"
         @directions = ([1, 6])
  Output: "cdab"

Example 3

  Input: $str = "coding"
         @directions = ([0, 4], [1, 2])
  Output: "dingco"

Example 4

  Input: $str = "planet"
         @directions = ([0, 11], [1, 4], [0, 2])
  Output: "netpla"

Example 5

  Input: $str = "z"
         @directions = ([0, 5], [1, 9])
  Output: "z"

Example 6

  Input: $str = "jubilee"
         @directions = ([0, 12], [1, 3], [0, 9])
  Output: "leejubi"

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
2. A string of lowercase English letters is entered on the command-line, follow-
   ed by a list of strings of the form "direction, amount", where direction is 0
   (left) or 1 (right), and amount is an unsigned integer.

=cut
#===============================================================================

use v5.38.2;       # Enables strictures
use warnings;
use Const::Fast;
use Test::More;

const my $USAGE => <<END;
Usage:
  perl $0 <str> [<directions> ...]
  perl $0

    <str>                 A string of lowercase English letters
    [<directions> ...]    A list of "direction, amount" pairs
END

#-------------------------------------------------------------------------------
BEGIN
#-------------------------------------------------------------------------------
{
    $| = 1;
    print "\nChallenge 402, Task #2: Circular String Rotations (Perl)\n\n";
}

#===============================================================================
MAIN:
#===============================================================================
{
    if (scalar @ARGV == 0)
    {
        run_tests();
    }
    else
    {
        my ($str, @dir_strs) = @ARGV;
            $str  =~ / ^ [a-z]* $ /x
                     or error( qq[Invalid input string "$str"] );
        my  $dirs =  parse_dirs( \@dir_strs );

        print  qq[Input:  \$str = "$str"\n];
        printf qq[        \@directions = (%s)\n],
               join ', ', map { '[' . join( ', ', @$_ ) . ']' } @$dirs;

        my $rotated = rotate_str( $str, $dirs );

        print  qq[Output: "$rotated"\n];
    }
}

#-------------------------------------------------------------------------------
sub rotate_str
#-------------------------------------------------------------------------------
{
    my ($str, $dirs) = @_;
    my  @chars = split //, $str;

    for my $dir (@$dirs)
    {
        if ($dir->[0] == 0)     # Rotate left
        {
            for (1 .. $dir->[1])
            {
                push @chars, shift @chars;
            }
        }
        else                    # Rotate right
        {
            for (1 .. $dir->[1])
            {
                unshift @chars, pop @chars;
            }
        }
    }

    return join '', @chars;
}

#-------------------------------------------------------------------------------
sub parse_dirs
#-------------------------------------------------------------------------------
{
    my ($dirs) = @_;
    my  @dirs;

    for my $dir_str (@$dirs)
    {
        $dir_str =~ / ^ (0|1) (?:,\s*|\s+) (\d+) $ /x
                 or error( qq[Invalid directions array "$dir_str"] );

        push @dirs, [$1, $2];
    }

    return \@dirs;
}

#-------------------------------------------------------------------------------
sub run_tests
#-------------------------------------------------------------------------------
{
    say 'Running the test suite';

    while (my $line = <DATA>)
    {
        chomp $line;

        my  ($test_name, $str, $expected, @dir_strs) = split / \| /x, $line;

        for ($test_name, $str, $expected, @dir_strs)
        {
            s/ ^ \s+   //x;
            s/   \s+ $ //x;
        }

        my $dirs    = parse_dirs( \@dir_strs );
        my $rotated = rotate_str( $str, $dirs );

        is $rotated, $expected, $test_name;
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
Example 1|hello  |hello  |1  3|0 3
Example 2|abcd   |cdab   |1  6
Example 3|coding |dingco |0  4|1 2
Example 4|planet |netpla |0 11|1 4|0 2
Example 5|z      |z      |0  5|1 9
Example 6|jubilee|leejubi|0 12|1 3|0 9
