use v6d;

################################################################################
=begin comment

Perl Weekly Challenge 405
=========================

TASK #1
-------
*Single Character Delta*

Submitted by: Mohammad Sajid Anwar

You are given two strings, $source and $target.

Write a script if you can transform $source into $target using exactly one of
the following operations.

  Insert: add one character into $source to form $target
  Delete: Remove one character from $source to form $target
  Replace: Change one character in $source to a different character to form
           $target

Example 1

  Input: $source = "ab"
         $target = "acb"
  Output: true

  Insert 'c' in 'ab'.

Example 2

  Input: $source = "1203"
         $target = "1213"
  Output: true

  Replace '0' with '1' in '1203'.

Example 3

  Input: $source = "a"
         $target = ""
  Output: true

  Delete 'a' from 'a'.

Example 4

  Input: $source = "cab"
         $target = "ad"
  Output: false

  Requires more than one edit.

Example 5

  Input: $source = "abc"
         $target = "abc"
  Output: false

  Zero edits needed.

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
2. Two strings, $source and $target, are entered on the command-line.

=end comment
#===============================================================================

use Test;

#-------------------------------------------------------------------------------
BEGIN
#-------------------------------------------------------------------------------
{
    "\nChallenge 405, Task #1: Single Character Delta (Raku)\n".put;
}

#===============================================================================
multi sub MAIN
(
    Str:D $source,                       #= Source string
    Str:D $target                        #= Target string
)
#===============================================================================
{
    qq[Input:  \$source = "$source"].put;
    qq[        \$target = "$target"].put;

    my Bool $can-transform = single-char-delta( $source, $target );

    "Output: %s\n".printf: $can-transform ?? 'true' !! 'false';
}

#===============================================================================
multi sub MAIN()                                  # No input: run the test suite
#===============================================================================
{
    run-tests();
}

#-------------------------------------------------------------------------------
sub single-char-delta( Str:D $source, Str:D $target --> Bool:D )
#-------------------------------------------------------------------------------
{
    my Bool $result = False;

    given $target.chars - $source.chars
    {
        when -1 { $result = differ-by-one( $target, $source ) }    # Delete
        when  0 { $result = replace-char\( $source, $target ) }    # Replace
        when +1 { $result = differ-by-one( $source, $target ) }    # Insert
    }

    return $result;
}

#-------------------------------------------------------------------------------
sub differ-by-one
(
    Str:D $shorter,
    Str:D $longer where { $longer.chars - $shorter.chars == 1 }
--> Bool:D
)
#-------------------------------------------------------------------------------
{
    my Bool $result   = True;
    my Str  @shrt-arr = $shorter.split: '', :skip-empty;
    my Str  @long-arr = $longer\.split: '', :skip-empty;
    my Int  $pivot    = -1;

    for 0 .. @shrt-arr.end -> UInt $i
    {
        if @shrt-arr[ $i ] ne @long-arr[ $i ]
        {
            $pivot = $i;
            last;
        }
    }

    if $pivot >= 0
    {
        for $pivot .. @shrt-arr.end -> UInt $i
        {
            if @shrt-arr[ $i ] ne @long-arr[ $i + 1 ]
            {
                $result = False;
                last;
            }
        }
    }

    return $result;
}

#-------------------------------------------------------------------------------
sub replace-char
(
    Str:D $source,
    Str:D $target where { $target.chars == $source.chars }
--> Bool:D
)
#-------------------------------------------------------------------------------
{
    my Str  @src-arr = $source.split: '', :skip-empty;
    my Str  @tgt-arr = $target.split: '', :skip-empty;
    my UInt $diffs   = 0;

    for 0 .. @src-arr.end -> UInt $i
    {
        ++$diffs if @src-arr[ $i ] ne @tgt-arr[ $i ];
    }

    return $diffs == 1;
}

#-------------------------------------------------------------------------------
sub run-tests()
#-------------------------------------------------------------------------------
{
    'Running the test suite'.put;

    for test-data.lines -> Str $line
    {
        my Str ($test-name, $source, $target, $expected) = $line.split: '|';

        for     $test-name, $source, $target, $expected
        {
            s/ ^ \s+   //;
            s/   \s+ $ //;
        }

        my Str $result = single-char-delta( $source, $target ) ?? 'true'
                                                               !! 'false';
        is $result, $expected, $test-name;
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
        Example 1   |ab  |acb   |true
        Example 2   |1203|1213  |true
        Example 3   |a   |      |true
        Example 4   |cab |ad    |false
        Example 5   |abc |abc   |false
        Both empty  |    |      |false
        Source empty|    |Z     |true
        2 diffs (1) |bcde|abcdef|false
        2 diffs (2) |acde|abcdef|false
        END
}

################################################################################
