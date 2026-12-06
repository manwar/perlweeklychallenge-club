use v6d;

################################################################################
=begin comment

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
2. A string of lowercase English letters is entered on the command-line, follow-
   ed by a list of strings of the form "direction, amount", where direction is 0
   (left) or 1 (right), and amount is an unsigned integer.

=end comment
#===============================================================================

use Test;

#-------------------------------------------------------------------------------
BEGIN
#-------------------------------------------------------------------------------
{
    "\nChallenge 402, Task #2: Circular String Rotations (Raku)\n".put;
}

#===============================================================================
multi sub MAIN
(
    Str:D $str,            #= A string of lowercase English letters
         *@directions      #= A list of "direction, amount" pairs
)
#===============================================================================
{
    $str ~~ / ^ <[ a..z ]>* $ / or error( qq[Invalid input string "$str"] );
    my Pair @dirs = parse-dirs( @directions );

    qq[Input:  \$str = "$str"].put;
    qq[        \@directions = (%s)\n].printf:
                @dirs.map( { '[' ~ .fmt( '%d, %d' ) ~ ']' } ).join: ', ';

    my Str $rotated = rotate-str( $str, @dirs );

    qq[Output: "$rotated"].put;
}

#===============================================================================
multi sub MAIN()                                  # No input: run the test suite
#===============================================================================
{
    run-tests();
}

#-------------------------------------------------------------------------------
sub rotate-str( Str:D $str, List:D[Pair:D] $dirs --> Str:D )
#-------------------------------------------------------------------------------
{
    my Str @chars = $str.split: '', :skip-empty;

    for @$dirs -> Pair $dir
    {
        if $dir.key == 0        # Rotate left
        {
            for 1 .. $dir.value
            {
                @chars.push:    @chars.shift;
            }
        }
        else                    # Rotate right
        {
            for 1 .. $dir.value
            {
                @chars.unshift: @chars.pop;
            }
        }
    }

    return join '', @chars;
}

#-------------------------------------------------------------------------------
sub parse-dirs( List:D[Str:D] $directions --> List:D[Pair:D] )
#-------------------------------------------------------------------------------
{
    my Pair @dirs;

    for @$directions -> Str $dir-str
    {
        $dir-str ~~ / ^ (0|1) [ \, \s* | \s+ ] (\d+) $ /
                 or error( qq[Invalid directions array "$dir-str"] );

        @dirs.push: +$0 => +$1;
    }

    return @dirs;
}

#-------------------------------------------------------------------------------
sub run-tests()
#-------------------------------------------------------------------------------
{
    'Running the test suite'.put;

    for test-data.lines -> Str $line
    {
        my Str ($test-name, $str, $expected,  @dir-strs) = $line.split: '|';

        for     $test-name, $str, $expected, |@dir-strs
        {
            s/ ^ \s+   //;
            s/   \s+ $ //;
        }

        my Pair @dirs    = parse-dirs( @dir-strs );
        my Str  $rotated = rotate-str( $str, @dirs );

        is $rotated, $expected, $test-name;
    }

    done-testing;
}

#-------------------------------------------------------------------------------
sub error( Str:D $message )
#-------------------------------------------------------------------------------
{
    "ERROR: $message".put;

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
        Example 1|hello  |hello  |1  3|0 3
        Example 2|abcd   |cdab   |1  6
        Example 3|coding |dingco |0  4|1 2
        Example 4|planet |netpla |0 11|1 4|0 2
        Example 5|z      |z      |0  5|1 9
        Example 6|jubilee|leejubi|0 12|1 3|0 9
        END
}

################################################################################
