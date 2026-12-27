#!/usr/bin/env perl

=pod

=encoding utf8

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
TITLE AND ATTRIBUTION:

Solution in Perl for The Weekly Challenge 405-2,
written by Robbie Hatley on Sun Dec 27, 2026.

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
PROBLEM DESCRIPTION:

Task 405-2: Substring Counter
Submitted by: Mohammad Sajid Anwar
You are given a string of lowercase English letters.
Write a script to find the total count of contiguous non-empty
substrings whose characters are all identical. Each positional
occurrence of a uniform substring is counted separately by
summing over every consecutive run of matching characters.

(See "# INPUTS:" section below for examples.)

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
PROBLEM NOTES:

Nested 3-part index loops will make this easy: at each start position, check all possible continuations.

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
IO NOTES:

Input is via either default data or @ARGV. If using @ARGV, provide one-or-more space-separated arguments.
Each argument must be a single-quoted string. For example:

./ch-2.pl 'pigment' 'aardvark' 'aaaaaaa'

Output is to STDOUT and will be each input followed by the corresponding output.

=cut

# ────────────────────────────────────────────────────────────────────────────────────────────────────────────
# PRAGMAS, MODULES, AND SUBS:

   use v5.40;
   use utf8::all;

   # How many same-char substrings are in a string?
   sub num_substrs ( $s ) {
      my $l = length($s);
      my $ns = 0;
      for    ( my $i =  0 ; $i < $l ; ++$i ) {
         for ( my $j = $i ; $j < $l ; ++$j ) {
            last if substr($s,$j,1) ne substr($s,$i,1);
            ++$ns;
         }
      }
      return $ns;
   }

# ────────────────────────────────────────────────────────────────────────────────────────────────────────────
# INPUTS:
my @strings = @ARGV ? @ARGV :
(
   'zzzz',    # 10
   'abcd',    #  4
   'xxyyxx',  #  9
   'bbbabbb', # 13
   'm',       #  1
);

# ────────────────────────────────────────────────────────────────────────────────────────────────────────────
# MAIN BODY OF PROGRAM:
for my $s (@strings) {
   say '';
   my $ns = num_substrs($s);
   say "String = \"$s\". Number of same-char substrings = $ns";
}
