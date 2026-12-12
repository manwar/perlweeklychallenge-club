#!/usr/bin/env perl

=pod

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
TITLE AND ATTRIBUTION:

Solution in Perl for The Weekly Challenge 403-2,
written by Robbie Hatley on Thu Dec 10, 2026.

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
PROBLEM DESCRIPTION:

Task 403-2: Balanced Number
Submitted by: Mohammad Sajid Anwar
You are given a string containing only digits. Write a script to
find out if the given number is balanced. A string of digits is
balanced if the sum of the digits at even indices is equal to the
sum of digits at odd indices.

(See "# INPUTS:" section below for examples.)

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
PROBLEM NOTES:

I first split each string into an array of digits, then calculate sums of the even-index and odd-index digits,
then return whether the two sums are equal.

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
IO NOTES:

Input is via either default data or @ARGV. If using @ARGV, provide one-or-more space-separated single-quoted
arguments. Each argument must be a string of digits. For example:

./ch-2.pl '13507' '02048376' '13243547' '52522525'

Output is to STDOUT and will be each input followed by the corresponding output.

=cut

# ────────────────────────────────────────────────────────────────────────────────────────────────────────────
# PRAGMAS, MODULES, AND SUBS:

   use v5.40;

   # Are the digits balanced?
   sub balanced ( $s ) {
      my $se = 0;
      my $so = 0;
      my @digits = split //, $s;
      0 == $_ % 2 ? ($se += $digits[$_])
                  : ($so += $digits[$_])
      for 0..$#digits;
      $se == $so;
   }

# ────────────────────────────────────────────────────────────────────────────────────────────────────────────
# INPUTS:
my @strings = @ARGV ? @ARGV : (  '11'  ,  '4202'  ,  '25'  ,  '937186'  ,  '998877'  );
# Expected outputs:              true      true     false      false         true

# ────────────────────────────────────────────────────────────────────────────────────────────────────────────
# MAIN BODY OF PROGRAM:
for my $s (@strings) {
   say '';
   say "String = $s";
   say "Balanced? ", (balanced($s) ? 'True.' : 'False.');
}
