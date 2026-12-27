#!perl
use strict;
use warnings FATAL => qw(all);

=prompt
You are given a string of lowercase English letters.

Write a script to find the total count of contiguous non-empty substrings whose characters are all identical. Each positional occurrence of a uniform substring is counted separately by summing over every consecutive run of matching characters.
Example 1

Input: $str = "zzzz"
Output: 10

Substrings ("z" × 4, "zz" × 3, "zzz" × 2, "zzzz" × 1) => 10.

Example 2

Input: $str = "abcd"
Output: 4

Substrings ("a", "b", "c", "d") have one distinct letter => 4.

Example 3

Input: $str = "xxyyxx"
Output: 9

Substrings ("xx", "yy", "xx") have lengths 2, 2, and 2.
Each contributes (2 x 3)/2 = 3 substrings => 3 + 3 + 3 = 9.

Example 4

Input: $str = "bbbabbb"
Output: 13

"bbb" (3 -> 6 substrings)
"a" (1 -> 1 substring)
"bbb" (3 -> 6 substrings)
6 + 1 + 6 = 13

Example 5

Input: $str = "m"
Output: 1
=cut




use Test2::V0 -no_srand => 1;


is(substring_counter("zzzz"), 10, "Example 1");
is(substring_counter("abcd"), 4, "Example 2");
is(substring_counter("xxyyxx"), 9, "Example 3");
is(substring_counter("bbbabbb"), 13, "Example 4");
is(substring_counter("m"), 1, "Example 5");

done_testing();



sub substring_counter
{
     my $str = $_[0];
     my @substrings; 

     push @substrings, ${^MATCH} while $str =~ /(?<chr>.)\k<chr>*/gp; 
     my $sum = 0;
     $sum += (length($_) * (length($_) + 1))/2 for @substrings;
     return $sum;
}
