#!/bin/perl

=pod

L<https://theweeklychallenge.org/blog/perl-weekly-challenge-404#TASK1>

Author: Niels 'PerlBoy' van Dijke

Task 1: Vowel Extractor
Submitted by: Mohammad Sajid Anwar

You are given a string of lowercase English letters.

Write a script to filter out every vowel (a, e, i, o, u) while preserving the
relative order of all remaining characters and return the resulting string, or
an empty string if no non-vowel characters remain.

=cut

use Test2::V0 qw(-no_srand);
use exact 'v5.32', -signatures;

sub vowelExtractor ($s) {
  $s =~ s/[aeiou]//gri; 
}

is(vowelExtractor('algorithm'),'lgrthm','Example 1');
is(vowelExtractor('uoiea'),'','Example 2');
is(vowelExtractor('rhythms'),'rhythms','Example 3');
is(vowelExtractor('baaabaa'),'bb','Example 4');
is(vowelExtractor('z'),'z','Example 5');

done_testing;
