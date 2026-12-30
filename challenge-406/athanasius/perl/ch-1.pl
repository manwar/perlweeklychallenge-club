#!perl

################################################################################
=comment

Perl Weekly Challenge 406
=========================

TASK #1
-------
*Abbreviation Magic*

Submitted by: Mohammad Sajid Anwar

You are given a string of lowercase English letters.

Write a script to create abbreviation of the given string using the expression:
first_char + str(length - 2) + last_char when the string size is > 2 otherwise
keep it as is.

Example 1

  Input: $str = "dig"
  Output: "d1g"

Example 2

  Input: $str = "internationalization"
  Output: "i18n"

Example 3

  Input: $str = "weekly"
  Output: "w4y"

Example 4

  Input: $str = "perl"
  Output: "p2l"

Example 5

  Input: $str = "challenge"
  Output: "c7e"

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
    print "\nChallenge 406, Task #1: Abbreviation Magic (Perl)\n\n";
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

        my $abbreviation = abbreviate( $str );

        print qq[Output: "$abbreviation"\n];
    }
    else
    {
        error( "Expected 1 or 0 arguments, found $argc" );
    }
}

#-------------------------------------------------------------------------------
sub abbreviate
#-------------------------------------------------------------------------------
{
    my ($str) =  @_;
        $str  =~ / ^ [a-z]* $ /x
                 or die qq["$str" is not a valid input string, stopped];

    my  $len  = length $str;

    return $len > 2 ? substr( $str, 0, 1 ) . ($len - 2) . substr( $str, -1, 1 )
                    : $str;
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

        my $abbreviation = abbreviate( $str );

        is $abbreviation, $expected, $test_name;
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
Example 1|dig                 |d1g
Example 2|internationalization|i18n
Example 3|weekly              |w4y
Example 4|perl                |p2l
Example 5|challenge           |c7e
Empty    |                    |
One char |t                   |t
Two chars|pq                  |pq
