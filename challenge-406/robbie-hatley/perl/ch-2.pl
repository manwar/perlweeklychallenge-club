#!/usr/bin/env perl

=encoding utf8

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
TITLE AND ATTRIBUTION:

Solution in Perl for The Weekly Challenge 406-2,
written by Robbie Hatley on Thu Dec 31, 2026.

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
PROBLEM DESCRIPTION:

Task 406-2: Equal Score
Submitted by: Mohammad Sajid Anwar
You are given a string of lowercase English letters. The score
of a string is the sum of the positions of its characters in the
alphabet, where a=1 , b=2 ... z=26.  Write a script to find out
if there exists an index i such that the given string can be
split into two non-empty substrings
str[0..i] and str[(i + 1)..(n - 1)]
that have equal scores. The score of a string is the sum of the
positions of its characters in the alphabets: a=1, b=2 etc.

(See "# INPUTS:" section below for examples.)

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
PROBLEM NOTES:

I'll attack this by making three subroutines:
1. sub cs # What is the "character score"?
2. sub ss # What is the "string score" (sum of character scores)?
3. sub es # Can string be split into two pieces with equal string score? Try all split points and see.

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
IO NOTES:

Input is via either default data or @ARGV. If using @ARGV, provide one-or-more space-separated arguments.
Each argument must be a single-quoted string. For example:

./ch-2.pl '' 'a' 'rehabilitation' 'abracadabra' 'endoplasmic' 'diverticulitis'

Output is to STDOUT and will be each input followed by the corresponding output.

=cut

# ────────────────────────────────────────────────────────────────────────────────────────────────────────────
# PRAGMAS, MODULES, AND SUBS:

   use v5.40;
   use utf8::all;
   use List::Util qw( sum0 );

   # What is the score of a character?
   sub cs ( $c ) {ord($c)-96;}

   # What is the score of a string?
   sub ss ( $s ) {sum0 map {cs $_} split //, $s}

   # Is a given string equalizable?
   sub es ( $s ) {
      my $l = length $s;
      for ( my $i = 0 ; $i <= $l-2 ; ++$i ) {
         my $s1 = ss substr $s ,   0  ,   $i+1    ;
         my $s2 = ss substr $s , $i+1 , $l-($i+1) ;
         last if $s1 > $s2;
         return true if $s1 == $s2;
      }
      return false;
   }

   # Is a given scalar a string of zero-or-more lower-case English letters?
   sub valid ( $s ) {
      $s =~ m/\A[a-z]*\z/;
   }

# ────────────────────────────────────────────────────────────────────────────────────────────────────────────
# INPUTS:
my @strings = @ARGV ? @ARGV : ( 'aa' , 'az' , 'fcba' , 'aaaa' , 'abed' );
# Expected results:             true   false   true     true     false

# ────────────────────────────────────────────────────────────────────────────────────────────────────────────
# MAIN BODY OF PROGRAM:
for my $s (@strings) {
   say '';
   say "Original string = \'$s\'";
   if ( ! valid $s ) {
      warn "Error: \'$s\' is not a string of zero-or-more lower-case English letters.\n";
      next;
   }
   my $e = es($s) ? 'True.' : 'False.';
   say "Equalizable? $e";
}
