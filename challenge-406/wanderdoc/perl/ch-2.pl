#!perl
use strict;
use warnings FATAL => qw(all);

=prompt
You are given a string of lowercase English letters.

The score of a string is the sum of the positions of its characters in the alphabet, where 'a' = 1, 'b' = 2, …, 'z' = 26.

Write a script to find out if there exists an index i such that the given string can be split into two non-empty substrings str[0..i] and str[(i + 1)..(n - 1)] that have equal scores. The score of a string is the sum of the positions of its characters in the alphabets: a=1, b=2 etc.
Example 1

Input: $str = "aa"
Output: true

Split at i = 0: Left "a" = 2, Right "a" = 2

Example 2

Input: $str = "az"
Output: false

Split at i = 0: Left "a" = 1, Right "z" = 26

Example 3

Input: $str = "fcba"
Output: true

Split at i = 0: Left "f" = 6 (length 1), Right "cba" = 3 + 2 + 1 = 6 (length 3)

Example 4

Input: $str = "aaaa"
Output: true

Split at i = 1: Left "aa" = 1 + 1 = 2, Right "aa" = 1 + 1 = 2

Example 5

Input: $str = "abed"
Output: false

i = 0: Left "a" = 1, Right "bed" = 11
i = 1: Left "ab" = 3, Right "ed" = 9
i = 2: Left "abe" = 8, Right "d" = 4
=cut


use List::Util qw(sum);
use Test2::V0 -no_srand => 1;

is(equal_score("aa"), 1, 'Example 1');
is(equal_score("az"), 0, 'Example 2');
is(equal_score("fcba"), 1, 'Example 3');
is(equal_score("aaaa"), 1, 'Example 4');
is(equal_score("abed"), 0, 'Example 5');

done_testing();

sub equal_score
{
     my $str = $_[0];
     my %dict;
     @dict{'a' .. 'z'} = 1 .. 26; 
     my @arr = map {$dict{$_}} split(//, $str);
     for my $idx ( 0 .. $#arr - 1 )
     {
          if (sum(@arr[0 .. $idx]) == sum(@arr[$idx + 1 .. $#arr]))
          {
               return 1;
          }
     }
     return 0;
}
