#!perl
use strict;
use warnings FATAL => qw(all);

=prompt
You are given a string of lowercase English letters.

Write a script to compute the total distance a single pointer travels from index 0 to type each character sequentially. At each step, the move cost is the absolute difference between the current position and the next character's position, assuming the keyboard layout 'qwertyuiopasdfghjklzxcvbnm'.
Example 1

Input: $str = "top"
Output: 9

't' (index 4) = | 0 - 4 | = 4
'o' (index 8) = | 4 - 8 | = 4
'p' (index 9) = | 9 - 8 | = 1
Total distance = 4 + 5 + 1 = 9

Example 2

Input: $str = "reed"
Output: 14

'r' (index 3)  = | 0 - 3  | = 3
'e' (index 2)  = | 3 - 2  | = 1
'e' (index 2)  = | 2 - 2  | = 0
'd' (index 12) = | 2 - 12 | = 10
Total distance = 3 + 1 + 0 + 10 = 14

Example 3

Input: $str = "zap"
Output: 29

'z' (index 19) = | 0 - 19| = 19
'a' (index 10) = |19 - 10| = 9
'p' (index 9)  = |10 - 9 | = 1
Total distance = 19 + 9 + 1 = 29

Example 4

Input: $str = "qqq"
Output: 0

'q' (index 0). Each 'q' in "qqq" is already at index 0, giving costs |0 - 0| = 0 for each step.
Total distance = 0 + 0 + 0 = 0

Example 5

Input: $str = "wer"
Output: 3

'w' (index 1) = |0 - 1| = 1
'e' (index 2) = |1 - 2| = 1
'r' (index 3) = |2 - 3| = 1
Total distance = 1 + 1 + 1 = 3
=cut

use Test2::V0 -no_srand => 1;

is(total_distance("top"), 9, "Example 5");
is(total_distance("reed"), 14, "Example 2");
is(total_distance("zap"), 29, "Example 3");
is(total_distance("qqq"), 0, "Example 4");
is(total_distance("wer"), 3, "Example 5");
done_testing();

sub total_distance
{
     my $str = $_[0];
     my %letters;
     @letters{split(//, 'qwertyuiopasdfghjklzxcvbnm')} = 0 .. 25;
     my @word = split(//, $str);

     my $sum = $letters{$word[0]};
     for my $idx ( 1 .. $#word )
     {
          $sum += abs($letters{$word[$idx - 1]} - $letters{$word[$idx]});
     }
     return $sum;
}
