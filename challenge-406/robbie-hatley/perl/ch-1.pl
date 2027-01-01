#!/usr/bin/env perl

=encoding utf8

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
TITLE AND ATTRIBUTION:

Solution in Perl for The Weekly Challenge 406-1,
written by Robbie Hatley on Thu Dec 31, 2026.

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
PROBLEM DESCRIPTION:

Task 406-1: Abbreviation Magic
Submitted by: Mohammad Sajid Anwar
You are given a string of lowercase English letters. Write a
script to create abbreviation of the given string using the
expression: first_char + str(length - 2) + last_char when the
string size is > 2 otherwise keep it as is.

(See "# INPUTS:" section below for examples.)

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
PROBLEM NOTES:

For strings sized 2-or-less, I'll just return the string. For strings over size 2, I'll use "sprintf" to
paste-together first char, size minus 2, and last char.

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
IO NOTES:

Input is via either default data or @ARGV. If using @ARGV, provide one-or-more space-separated single-quoted
arguments. Each argument must be a string of characters.
For example:

./ch-1.pl 'Imma bear!' 'thếgiớichìmtrongbóngtối' 'phototelegraphy' '癶底璍镜紹筪阚呚洵呛鱼赮騾荨夶'

Output is to STDOUT and will be each input followed by the corresponding output.

=cut

# ────────────────────────────────────────────────────────────────────────────────────────────────────────────
# PRAGMAS, MODULES, AND SUBS:

   use v5.40;
   use utf8::all;

   # Abbreviate a string:
   sub i18n ( $s ) {
      my $l = length($s);
      return $s if $l <= 2;
      sprintf "%s%u%s", substr($s,0,1), $l-2, substr($s,-1,1);
   }

# ────────────────────────────────────────────────────────────────────────────────────────────────────────────
# INPUTS:
my @strings = @ARGV ? @ARGV : ( 'dig' , 'internationalization' , 'weekly' , 'perl' , 'challenge' );
# Expected outputs:              d1g              i18n             w4y        p2l        c7e

# ────────────────────────────────────────────────────────────────────────────────────────────────────────────
# MAIN BODY OF PROGRAM:
for my $s (@strings) {
   say '';
   say "Original string = $s";
   my $a = i18n $s;
   say "Abbrev.  string = $a";
}
