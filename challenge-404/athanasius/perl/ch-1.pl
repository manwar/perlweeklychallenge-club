#!perl

################################################################################
=comment

Perl Weekly Challenge 404
=========================

TASK #1
-------
*Vowel Extractor*

Submitted by: Mohammad Sajid Anwar

You are given a string of lowercase English letters.

Write a script to filter out every vowel (a, e, i, o, u) while preserving the
relative order of all remaining characters and return the resulting string, or
an empty string if no non-vowel characters remain.

Example 1

  Input: $str = "algorithm"
  Output: "lgrthm"

  The vowels 'a' and 'o' are removed, leaving 'l', 'g', 'r', 't', 'h', 'm' in
  order.

Example 2

  Input: $str = "uoiea"
  Output: ""

  Every character in the input is one of the five vowels, so all characters are
  dropped.

Example 3

  Input: $str = "rhythms"
  Output: "rhythms"

Example 4

  Input: $str = "baaabaa"
  Output: "bb"

Example 5

  Input: $str = "z"
  Output: "z"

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
    print "\nChallenge 404, Task #1: Vowel Extractor (Perl)\n\n";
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

        my $filtered = extract_vowels( $str );

        print qq[Output: "$filtered"\n];
    }
    else
    {
        error( "Expected 1 or 0 arguments, found $argc" );
    }
}

#-------------------------------------------------------------------------------
sub extract_vowels
#-------------------------------------------------------------------------------
{
    my ($str) =  @_;
        $str  =~ / ^ [a-z]* $ /x
                 or die qq["$str" is not a valid input string, stopped];

    return $str =~ tr/aeiou//dr;
}

#-------------------------------------------------------------------------------
sub run_tests
#-------------------------------------------------------------------------------
{
    print "Running the test suite\n";

    while (my $line = <DATA>)
    {
        chomp $line;

        my  ($test_name, $str, $expected) = split / \| /x, $line;

        for ($test_name, $str, $expected)
        {
            s/ ^ \s+   //x;
            s/   \s+ $ //x;
        }

        my $filtered = extract_vowels( $str );

        is $filtered, $expected, $test_name;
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
Example 1|algorithm|lgrthm
Example 2|uoiea    |
Example 3|rhythms  |rhythms
Example 4|baaabaa  |bb
Example 5|z        |z
