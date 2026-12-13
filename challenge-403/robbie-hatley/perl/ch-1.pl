#!/usr/bin/env perl

=pod

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
TITLE AND ATTRIBUTION:

Solution in Perl for The Weekly Challenge 403-1,
written by Robbie Hatley on Thu Dec 10, 2026.

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
PROBLEM DESCRIPTION:

Task 403-1: Odd Letters
Submitted by: Mohammad Sajid Anwar
You are given a positive integer. Write a script to convert each
digit in the given integer into its equivalent lowercase English
word (‘zero’ to ’nine’) and return count of letters that appear
odd number of times.

(See "# INPUTS:" section below for examples.)

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
PROBLEM NOTES:

I start by making an array of digit names corresponding to their indices:
my @digits = ('zero','one','two','three','four','five','six','seven','eight','nine');
I then substitute the digit name for each digit in input variable $x.
I then split $x to get a list of letters.
Then for each letter, I increment its value in hash %h.
Then for each key $_, if $h{$_} is odd, I increment variable $nol (which starts at 0).
Finally, I return $nol.

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
IO NOTES:

Input is via either default data or @ARGV. If using @ARGV, provide one-or-more space-separated arguments.
Each argument must be a positive integer. For example:

./ch-1.pl 347865 82 46 97 148 11111 275

Output is to STDOUT and will be each input followed by the number of letters appearing an odd number of times.

=cut

# ────────────────────────────────────────────────────────────────────────────────────────────────────────────
# PRAGMAS, MODULES, AND SUBS:

   use v5.40;

   my @digits = ( 'zero', 'one', 'two',   'three', 'four',
                  'five', 'six', 'seven', 'eight', 'nine');

   # How many letters appear an odd number of times?
   sub num_odd_letters ( $x ) {
      my %h;
      my $nol = 0;
      ++$h{$_} for (split //, $x =~ s/(\d)/$digits[$1]/ger);
      1==$h{$_}%2 and ++$nol for keys %h;
      $nol;
   }

# ────────────────────────────────────────────────────────────────────────────────────────────────────────────
# INPUTS:
my @ints = @ARGV ? @ARGV : ( 5 , 33 , 12 , 204 , 123 );
# Expected outputs:          4    0    4     7     5

# ────────────────────────────────────────────────────────────────────────────────────────────────────────────
# MAIN BODY OF PROGRAM:
for my $x (@ints) {
   say '';
   say "Integer = $x";
   my $nol = num_odd_letters($x);
   say "Number of letters appearing an odd number of times = $nol";
}
