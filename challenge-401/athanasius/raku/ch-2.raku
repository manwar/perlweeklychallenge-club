use v6d;

################################################################################
=begin comment

Perl Weekly Challenge 401
=========================

TASK #2
-------
*Reconstruct Digits*

Submitted by: Mohammad Sajid Anwar

You are given a string containing an out-of-order English representation of
digits 0-9.

Write a script to return the digits in ascending order.

Example 1

  Input: $str = "zroezerotwotwotwo"
  Output: "00222"

  'z' appears two times => two "zero"
  'w' appears three times => three "two"

Example 2

  Input: $str = "sveeeinght"
  Output: "78"

  'g' appears one time => one "eight"
  Removing the letters of "eight" leaves "sveen".
  Now 'v' appears one time => one "seven"

Example 3

  Input: $str = "onenineninefive"
  Output: "1599"

  'f' appears one time => one "five"
  After removing "five", 'o' appears one time => one "one".
  The remaining letters are "ninenine", where 'i' appears two times => two
  "nine".

Example 4

  Input: $str = "zeroonetwothreeeightfivesixsevenninefour"
  Output: "0123456789"

  The input contains the scrambled letters of every single digit from 0 through
  9 exactly once:
  "zero", "one", "two", "three", "four", "five", "six", "seven", "eight",
  "nine".

Example 5

  Input: $str = "ninenineninenine"
  Output: "9999"

  Character counts: 'n' = 8, 'i' = 4, 'e' = 4.
  Every set of letters matches "nine", giving four 9s.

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
2. A string, containing an out-of-order English representation of digits 0-9, is
   entered on the command-line.
3. If extra letters remain after all digit names have been extracted from the
   input string, the extra letters are reported with a warning, but the digits
   found are still given as the output. However, if a digit name is detected but
   cannot be completed, an error is reported and the script terminates.

=end comment
#===============================================================================

use Test;

my constant @TIERS = Array[Hash].new:
                     { g => :8eight, u => :4four,  w => :2two,  x => :6six,
                       z => :0zero },
                     { f => :5five },
                     { v => :7seven, h => :3three, i => :9nine, o => :1one };

#-------------------------------------------------------------------------------
BEGIN
#-------------------------------------------------------------------------------
{
    "\nChallenge 401, Task #2: Reconstruct Digits (Raku)\n".put;
}

#===============================================================================
multi sub MAIN
(
    Str:D $str   #= String: an out-of-order English representation of digits 0-9
)
#===============================================================================
{
    qq[Input:  \$str = "$str"].put;

    my Str $digit-str = reconstruct-digits( $str );

    qq[Output: "$digit-str"].put;
}

#===============================================================================
multi sub MAIN()                                  # No input: run the test suite
#===============================================================================
{
    run-tests();
}

#-------------------------------------------------------------------------------
sub reconstruct-digits( Str:D $str --> Str:D )
#-------------------------------------------------------------------------------
{
    my UInt @digits;
    my UInt %letter-count{Str};
          ++%letter-count{$_} for $str.split: '', :skip-empty;

    for @TIERS -> Hash $tier
    {
        extract-digits( $tier, %letter-count, @digits );
    }

    if %letter-count.keys.elems > 0
    {
        my Str @unused;
        @unused.push: $_ x %letter-count{$_} for %letter-count.keys;

        qq[WARNING: The letter%s "%s" cannot be used\n].printf:
            (@unused.elems == 1 ?? '' !! 's'), @unused.sort.join;
    }

    return @digits.sort.join;
}

#-------------------------------------------------------------------------------
sub extract-digits( Hash:D $tier, Hash:D $letter-count, List:D[UInt:D] $digits )
#-------------------------------------------------------------------------------
{
    for $tier.keys -> Str $digit-id
    {
        while $letter-count{$digit-id}:exists && $letter-count{$digit-id} > 0
        {
            $digits.push:   $tier{$digit-id}.value;
            my Str @chars = $tier{$digit-id}.key.split: '', :skip-empty;

            for @chars -> Str $char
            {
                error( qq[Cannot complete digit "{ $tier{$digit-id}.key }"] )
                       unless $letter-count{$char}:exists &&
                              $letter-count{$char} > 0;

              --$letter-count{$char};
                $letter-count{$char}:delete if $letter-count{$char} == 0;
            }
        }
    }
}

#-------------------------------------------------------------------------------
sub run-tests()
#-------------------------------------------------------------------------------
{
    'Running the test suite'.put;

    for test-data.lines -> Str $line
    {
        my Str ($test-name, $str, $expected) = $line.split: '|';

        for     $test-name, $str, $expected
        {
            s/ ^ \s+   //;
            s/   \s+ $ //;
        }

        my Str $digit-str = reconstruct-digits( $str );

        is $digit-str, $expected, $test-name;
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
        Example 1|zroezerotwotwotwo                       |00222
        Example 2|sveeeinght                              |78
        Example 3|onenineninefive                         |1599
        Example 4|zeroonetwothreeeightfivesixsevenninefour|0123456789
        Example 5|ninenineninenine                        |9999
        END
}

################################################################################
