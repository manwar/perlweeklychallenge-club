#!/usr/bin/env perl

=pod

=encoding utf8

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
TITLE AND ATTRIBUTION:

Solution in Perl for The Weekly Challenge 405-1,
written by Robbie Hatley on Sun Dec 27, 2026.

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
PROBLEM DESCRIPTION:

Task 405-1: Single Character Delta
Submitted by: Mohammad Sajid Anwar
You are given two strings, $source and $target. Write a script to
determine if you can transform $source into $target using exactly
one of the following operations.

Insert:  Add one character into $source to form $target.
Delete:  Remove one character from $source to form $target.
Replace: Change one character in $source to a different character
         to form $target.

(See "# INPUTS:" section below for examples.)

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
PROBLEM NOTES:

Since I only need to DETERMINE WHETHER these operations can be done, I don't need to actually do them as
specified, only check if they CAN be done.

This problem is logically equivalent to the following: If the strings are equal length, if the number of
differences is exactly 1 then return true, else return false. If the strings differ in length by more than 1,
return false. If the strings differ in length by 1, try removing each character from the longer string to see
if the shorter results; if so, return true; if not, return false.

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
IO NOTES:

Input is via either default data or @ARGV. If using @ARGV, provide one-or-more space-separated single-quoted
arguments. Each argument must be a comma-separated pair of strings.
For example:

./ch-1.pl 'rat,cat' 'horse,tangerine' '378654,37864'

Output is to STDOUT and will be each input followed by the corresponding output.

=cut

# ────────────────────────────────────────────────────────────────────────────────────────────────────────────
# PRAGMAS, MODULES, AND SUBS:

   use v5.40;
   use utf8::all;

   # Can one string be transmuted to another
   # by making a single-character change?
   sub one_char ( $s1, $s2 ) {
      # What's the difference in lengths?
      my $dl = abs(length($s1)-length($s2));

      # If delta length is more than 1, return false:
      if ( $dl > 1 ) {return false;}

      # Else if delta length is 1, try removing characters
      # from the longer string in order to make the shorter:
      elsif ( $dl == 1 ) {
         my ($longer, $shorter);
         if ( length($s1) > length($s2) )
            {$longer = $s1; $shorter = $s2;}
         else
            {$longer = $s2; $shorter = $s1;}
         my $l = length($longer);
         for my $idx ( 0 .. $l-1 ) {
            my $reduced = $longer;
            substr($reduced, $idx, 1, '');
            return true if $reduced eq $shorter;
         }
         return false;
      }

      # Else $dl is 0, so return true if the number of
      # differences is 1, else return false:
      else {
         my $num_diffs = 0;
         my $l = length($s1);
         for my $idx ( 0 .. $l-1 ) {
            substr($s1, $idx, 1) ne substr($s2, $idx, 1)
            and ++$num_diffs;
         }
         if ( $num_diffs == 1 ) {return true;}
         else                   {return false;}
      }
   }

   # Parse comma-separated lists:
   sub parse_args ( @bash_args ) {
      my @args = ();
      foreach my $bash_arg (@bash_args) {
         push @args, [split /,/, $bash_arg, -1];
      }
      return @args;
   }

# ────────────────────────────────────────────────────────────────────────────────────────────────────────────
# INPUTS:
my @arrays = @ARGV ? parse_args(@ARGV) :
(
   [ 'ab'   , 'acb'  ], # true
   [ '1203' , '1213' ], # true
   [ 'a'    , ''     ], # true
   [ 'cab'  , 'ad'   ], # false
   [ 'abc'  , 'abc'  ], # false
);

# ────────────────────────────────────────────────────────────────────────────────────────────────────────────
# MAIN BODY OF PROGRAM:
for my $aref (@arrays) {
   say '';
   my $s1 = $aref->[0];
   my $s2 = $aref->[1];
   say "String1 = \"$s1\"  String2 = \"$s2\"";
   my $oc = one_char($s1,$s2) ? 'True.' : 'False.';
   say "Can convert one to the other with single-character change? $oc";
}
