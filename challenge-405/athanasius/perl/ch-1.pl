#!perl

################################################################################
=comment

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
2. Two strings, $source and $target, are entered on the command-line.

=cut
#===============================================================================

use v5.38.2;       # Enables strictures
use warnings;
use boolean;
use Const::Fast;
use Devel::Assert  qw( on );
use Test::More;

const my $USAGE => <<END;
Usage:
  perl $0 <source> <target>
  perl $0

    <source>    Source string
    <target>    Target string
END

#-------------------------------------------------------------------------------
BEGIN
#-------------------------------------------------------------------------------
{
    $| = 1;
    print "\nChallenge 404, Task #1: Single Character Delta (Perl)\n\n";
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
    elsif ($argc == 2)
    {
        my ($source, $target) = @ARGV;

        print qq[Input:  \$source = "$source"\n];
        print qq[        \$target = "$target"\n];

        my $can_transform = single_chr_delta( $source, $target );

        printf "Output: %s\n", $can_transform ? 'true' : 'false';
    }
    else
    {
        error( "Expected 0 or 2 arguments, found $argc" );
    }
}

#-------------------------------------------------------------------------------
sub single_chr_delta
#-------------------------------------------------------------------------------
{
    my ($source, $target) = @_;
    my  $result = false;
    my  $diff   = length( $target ) - length( $source );

    if    ($diff == -1)     # Delete
    {
        $result = differ_by_1( $target, $source );
    }
    elsif ($diff ==  0)     # Replace
    {
        $result = replace_chr( $source, $target );
    }
    elsif ($diff == +1)     # Insert
    {
        $result = differ_by_1( $source, $target );
    }

    return $result;
}

#-------------------------------------------------------------------------------
sub differ_by_1
#-------------------------------------------------------------------------------
{
    my ($shorter, $longer) = @_;

    assert length( $longer ) - length( $shorter ) == 1;

    my $result   = true;
    my @shrt_arr = split //, $shorter;
    my @long_arr = split //, $longer;
    my $pivot    = -1;

    for my $i (0 .. $#shrt_arr)
    {
        if ($shrt_arr[ $i ] ne $long_arr[ $i ])
        {
            $pivot = $i;
            last;
        }
    }

    if ($pivot >= 0)
    {
        for my $i ($pivot .. $#shrt_arr)
        {
            if ($shrt_arr[ $i ] ne $long_arr[ $i + 1 ])
            {
                $result = false;
                last;
            }
        }
    }

    return $result;
}

#-------------------------------------------------------------------------------
sub replace_chr
#-------------------------------------------------------------------------------
{
    my ($source, $target) = @_;

    assert length( $source ) == length( $target );

    my @src_arr = split //, $source;
    my @tgt_arr = split //, $target;
    my $diffs   = 0;

    for my $i (0 .. $#src_arr)
    {
        ++$diffs if $src_arr[ $i ] ne $tgt_arr[ $i ];
    }

    return $diffs == 1;
}

#-------------------------------------------------------------------------------
sub run_tests
#-------------------------------------------------------------------------------
{
    print "Running the test suite\n";

    while (my $line = <DATA>)
    {
        chomp $line;

        my  ($test_name, $source, $target, $expected) = split / \| /x, $line;

        for ($test_name, $source, $target, $expected)
        {
            s/ ^ \s+   //x;
            s/   \s+ $ //x;
        }

        my $can_transform = single_chr_delta( $source, $target ) ? 'true'
                                                                 : 'false';
        is $can_transform, $expected, $test_name;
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
Example 1   |ab  |acb   |true
Example 2   |1203|1213  |true
Example 3   |a   |      |true
Example 4   |cab |ad    |false
Example 5   |abc |abc   |false
Both empty  |    |      |false
Source empty|    |Z     |true
2 diffs (1) |bcde|abcdef|false
2 diffs (2) |acde|abcdef|false
