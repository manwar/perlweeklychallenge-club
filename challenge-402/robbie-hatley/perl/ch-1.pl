#!/usr/bin/env perl

=pod

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
TITLE AND ATTRIBUTION:

Solution in Perl for The Weekly Challenge 402-1,
written by Robbie Hatley on Wed Dec 02, 2026.

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
PROBLEM DESCRIPTION:

Task 402-1: Letters Only Hex
Submitted by: Mohammad Sajid Anwar
You are given a string representing a decimal integer >= 1
without leading zeros. Write a script that to convert the given
string into its uppercase hexadecimal representation. Replace
every digit ‘0’ with the letter ‘O’, also replace every digit ‘1’
with the letter ‘I’. The resulting string should only contain
characters: ‘A’, ‘B’, ‘C’, ‘D’, ‘E’, ‘F’, ‘I’, and ‘O’.

(See "# INPUTS:" section below for examples.)

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
PROBLEM NOTES:

To solve this problem, I'll use the excellent base-conversion routines in CPAN module "Math::BigInt" to make
the hex version, use "y" to transliterate all "01" to "OI", then check to see if the result matches
"/^[ABCDEFIO]+$/". If it does, return the result; else, return ''.

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
IO NOTES:

Input is via either default data or @ARGV. If using @ARGV, provide one-or-more space-separated single-quoted
arguments. Each argument must be a decimal expansion of a positive integer with no leading zero.
For example:

./ch-1.pl '-17' '161' '205' '40990' '54268' '64257' 'Fred'

Output is to STDOUT and will be each input followed by the corresponding output.

=cut

# ────────────────────────────────────────────────────────────────────────────────────────────────────────────
# PRAGMAS, MODULES, AND SUBS:

   use v5.40;
   use utf8::all;
   use Math::BigInt;

   # Return the letters-only hex representation of a positive
   # integer, or '' if no such representation exists:
   sub letters_only_hex ( $x ) {
      return '' unless $x =~ m/\A[1-9][0-9]*\z/;
      my $hex = Math::BigInt->new($x)->to_hex();
      $hex =~ y/abcdef01/ABCDEFOI/;
      return '' unless $hex =~ m/\A[ABCDEFOI]+\z/;
      $hex;
   }

# ────────────────────────────────────────────────────────────────────────────────────────────────────────────
# INPUTS:
my @ints = @ARGV ? @ARGV : ( 16 , 10 , 2748 , 4098 , 68719476735 );
# Expected outputs =         IO   A    ABC    ''     FFFFFFFFF

# ────────────────────────────────────────────────────────────────────────────────────────────────────────────
# MAIN BODY OF PROGRAM:
for my $int (@ints) {
   say '';
   my $loh = letters_only_hex($int);
   say "Int = $int   Letters-Only Hex = $loh";
}
