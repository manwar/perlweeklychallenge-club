#!perl
use strict;
use warnings FATAL => qw(all);

=prompt
You are given a string of lowercase English letters.

Write a script to filter out every vowel (a, e, i, o, u) while preserving the relative order of all remaining characters and return the resulting string, or an empty string if no non-vowel characters remain.
Example 1

Input: $str = "algorithm"
Output: "lgrthm"

The vowels 'a' and 'o' are removed, leaving 'l', 'g', 'r', 't', 'h', 'm' in order.

Example 2

Input: $str = "uoiea"
Output: ""

Every character in the input is one of the five vowels, so all characters are dropped.

Example 3

Input: $str = "rhythms"
Output: "rythms"

Example 4

Input: $str = "baaabaa"
Output: "bb"

Example 5

Input: $str = "z"
Output: "z"

=cut


use Test2::V0 -no_srand => 1;
is(vowel_ex("algorithm"), "lgrthm", "Example 1");
is(vowel_ex("uoiea"), "", "Example 2");
is(vowel_ex("rhythms"), "rhythms", "Example 3");
is(vowel_ex("baaabaa"), "bb", "Example 4");
is(vowel_ex("z"), "z", "Example 5");
done_testing();


sub vowel_ex
{
     my $str = $_[0];
     $str =~ tr/aeiou//ds;
     return $str;
}
