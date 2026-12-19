#!/usr/bin/env perl

=pod

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
TITLE AND ATTRIBUTION:

Solution in Perl for The Weekly Challenge 404-1,
written by Robbie Hatley on Tue Dec 15, 2026.

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
PROBLEM DESCRIPTION:

Task 404-1: Vowel Extractor
Submitted by: Mohammad Sajid Anwar
You are given a string of lowercase English letters. Write a
script to filter out every vowel (a, e, i, o, u) while preserving
the relative order of all remaining characters and return the
resulting string, or an empty string if no non-vowel characters
remain.

(See "# INPUTS:" section below for examples.)

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
PROBLEM NOTES:

I solve this by first using the "NFD" function from the "Unicode::Normalize" CPAN module to detach any
combining marks from letters, then I use Perl's "s" operator to remove each vowel and any trailing combining
marks (if any), then finally I use "NFC" to recompose combining marks back onto letters where possible.
That way, this script works with Vietnamese, French, and English.

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
IO NOTES:

Input is via either default data or @ARGV. If using @ARGV, provide one-or-more space-separated arguments.
Each argument must be a single-quoted string. For example:

./ch-1.pl 'He ate some ham.' 'Con lợn đất khiêu vũ với con nhím.' 'L’oryctérope a dansé avec le porc-épic.' ''

Output is to STDOUT and will be each input followed by the corresponding output.

=cut

# ────────────────────────────────────────────────────────────────────────────────────────────────────────────
# PRAGMAS, MODULES, AND SUBS:

   use v5.40;
   use utf8::all;
   use Unicode::Normalize qw( NFD NFC );

   # Extract vowels.
   sub vowel_extractor  ( $s ) {
      NFC(NFD($s) =~ s/[aeiouAEIOU]\pM*//gr);
   }

# ────────────────────────────────────────────────────────────────────────────────────────────────────────────
# INPUTS:
my @strings = @ARGV ? @ARGV : ('algorithm', 'uoiea', 'rhythms', 'baaabaa', 'z');
# Expected outputs:              'lgrthm'      ''    'rhythms'     'bb'    'z'

# ────────────────────────────────────────────────────────────────────────────────────────────────────────────
# MAIN BODY OF PROGRAM:
for my $s (@strings) {
   say '';
   say "Original  string: '$s'";
   my $t = vowel_extractor($s);
   say "Vowelless string: '$t'";
}
