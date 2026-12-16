#!/usr/bin/env perl

=pod

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
TITLE AND ATTRIBUTION:

Solution in Perl for The Weekly Challenge 404-2,
written by Robbie Hatley on Tue Dec 15, 2026.

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
PROBLEM DESCRIPTION:

Task 404-2: Total Distance
Submitted by: Mohammad Sajid Anwar
You are given a string of lowercase English letters. Write a
script to compute the total distance a single pointer travels
from index 0 to type each character sequentially. At each step,
the move cost is the absolute difference between the current
position and the next character’s position, assuming the keyboard
layout 'qwertyuiopasdfghjklzxcvbnm'.

(See "# INPUTS:" section below for examples.)

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
PROBLEM NOTES:

To solve this problem, I use the following procedure (which will work for Vietnamese, French, and English):
1. I first make a hash of the keyboard layout with key being letter and value being index.
2. I then use the "NFD" function from the "Unicode::Normalize" CPAN module to detach any combining marks from
   the letters of the input.
3. I then lower-case the result of that.
4. I then use Perl's "s///" operator to remove any characters other than [a-z].
5. I then sum and return the distances moved (which are the absolute values of differences of indices).

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
IO NOTES:

Input is via either default data or @ARGV. If using @ARGV, provide one-or-more space-separated arguments.
Each argument must be a single-quoted string. For example:

./ch-2.pl 'DIVERTICULITIS' 'Khiêu?' 'Oryctérope!' ''

Output is to STDOUT and will be each input followed by the corresponding output.

=cut

# ────────────────────────────────────────────────────────────────────────────────────────────────────────────
# PRAGMAS, MODULES, AND SUBS:

   use v5.40;
   use utf8::all;
   use Unicode::Normalize 'NFD';

   # Total distance:
   sub total_distance ( $s ) {
      # Hash the keyboard:
      my %kh;
      my @kb = split //, 'qwertyuiopasdfghjklzxcvbnm';
      for my $pos ( 0 .. $#kb ) {
         $kh{$kb[$pos]} = $pos;
      }
      # Decompose combining marks:
      my $d = NFD $s;
      # Convert to lower-case:
      my $l = lc $d;
      # Delete all but [a-z]:
      my $a = $l =~ s/[^a-z]//gr;
      # Get array of input letters:
      my @letters = split //, $a;
      # Compute total distance traveled:
      my $td = scalar(@letters) ? $kh{$letters[0]} : 0;
      for my $idx ( 1 .. $#letters ) {
         $td += abs($kh{$letters[$idx]} - $kh{$letters[$idx-1]});
      }
      # Return total distance traveled:
      $td;
   }

# ────────────────────────────────────────────────────────────────────────────────────────────────────────────
# INPUTS:
my @strings = @ARGV ? @ARGV : ('top', 'reed', 'zap', 'qqq', 'wer');
# Expected outputs:              9      14      29     0      3

# ────────────────────────────────────────────────────────────────────────────────────────────────────────────
# MAIN BODY OF PROGRAM:
for my $s (@strings) {
   say '';
   say "String: '$s'";
   my $d = total_distance($s);
   say "Total distance traveled: $d"
}
