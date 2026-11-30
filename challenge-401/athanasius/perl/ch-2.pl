#!perl

################################################################################
=comment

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
2. A string, containing an out-of-order English representation of digits 0-9, is
   entered on the command-line.
3. If extra letters remain after all digit names have been extracted from the
   input string, the extra letters are reported with a warning, but the digits
   found are still given as the output. However, if a digit name is detected but
   cannot be completed, an error is reported and the script terminates.

=cut
#===============================================================================

use v5.38.2;       # Enables strictures
use warnings;
use Const::Fast;
use Test::More;

const my @TIERS => (
                       {
                           g => [ eight => 8 ], u => [ four  => 4 ],
                           w => [ two   => 2 ], x => [ six   => 6 ],
                           z => [ zero  => 0 ]
                       },
                       {
                           f => [ five  => 5 ]
                       },
                       {
                           v => [ seven => 7 ], h => [ three => 3 ],
                           i => [ nine  => 9 ], o => [ one   => 1 ]
                       }
                   );

const my $USAGE => <<END;
Usage:
  perl $0 <str>
  perl $0

    <str>    String: an out-of-order English representation of digits 0-9
END

#-------------------------------------------------------------------------------
BEGIN
#-------------------------------------------------------------------------------
{
    $| = 1;
    print "\nChallenge 401, Task #2: Reconstruct Digits (Perl)\n\n";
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
        my $str = $ARGV[0];

        print qq[Input:  \$str = "$str"\n];

        my $digit_str = reconstruct_digits( $str );

        print qq[Output: "$digit_str"\n];
    }
    else
    {
        error( "Expected 1 or 0 arguments, found $argc" );
    }
}

#-------------------------------------------------------------------------------
sub reconstruct_digits
#-------------------------------------------------------------------------------
{
    my ($str) = @_;
    my  @digits;
    my  %letter_count;
      ++$letter_count{ $_ } for split //, $str;

    for my $tier (@TIERS)
    {
        extract_digits( $tier, \%letter_count, \@digits );
    }

    if (scalar keys %letter_count > 0)
    {
        my   @unused;
        push @unused, ($_) x $letter_count{$_} for keys %letter_count;

        printf qq[WARNING: The letter%s "%s" cannot be used\n],
               (scalar @unused == 1 ? '' : 's'), join '', sort @unused;
    }

    return join '', sort @digits;
}

#-------------------------------------------------------------------------------
sub extract_digits
#-------------------------------------------------------------------------------
{
    my ($digit_sets, $letter_count, $digits) = @_;

    for my $key (keys %$digit_sets)
    {
        while (exists $letter_count->{$key} && $letter_count->{$key} > 0)
        {
            push @$digits, $digit_sets->{$key}[1];
            my   @chars = split //, $digit_sets->{$key}[0];

            for my $char (@chars)
            {
                error( qq[Cannot complete digit "$digit_sets->{$key}[0]"] )
                       unless exists $letter_count->{$char} &&
                                     $letter_count->{$char} > 0;

                --$letter_count->{$char};

                delete $letter_count->{$char} if $letter_count->{$char} == 0;
            }
        }
    }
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

        my $digit_str = reconstruct_digits( $str );

        is $digit_str, $expected, $test_name;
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
Example 1|zroezerotwotwotwo                       |00222
Example 2|sveeeinght                              |78
Example 3|onenineninefive                         |1599
Example 4|zeroonetwothreeeightfivesixsevenninefour|0123456789
Example 5|ninenineninenine                        |9999
