#!perl
use strict;
use warnings FATAL => qw(all);

=prompt
You are given a string containing only digits.

Write a script to find out if the given number is balanced. A string of digits is balanced if the sum of the digits at even indices is equal to the sum of digits at odd indices.
Example 1

Input: $num = "11"
Output: true

Odd: 1
Even: 1


Example 2

Input: $num = "4202"
Output: true

Odd:  4,0 => 4 + 0 => 4
Even: 2,2 => 2 + 2 => 4

Example 3

Input: $num = "25"
Output: false

Example 4

Input: $num = "937186"
Output: false

Odd: 9,7,8 => 9 + 7 + 8 => 24
Even: 3,1,6 => 3 + 1 + 6 => 10



Example 5

Input: $num = "998877"
Output: true

=cut



use List::Util qw(sum);
use Test2::V0 -no_srand => 1;
is(balanced_number(11), 1, "Example 1");
is(balanced_number(4202), 1, "Example 2");
is(balanced_number(25), 0, "Example 3");
is(balanced_number(937186), 0, "Example 4");
is(balanced_number(998877), 1, "Example 5");
done_testing();

sub balanced_number
{
     my $num = $_[0];
     my @digits = split(//, $num);
     return
          sum(@digits[grep { $_ % 2 == 0 } 0 .. $#digits])
          ==
          sum(@digits[grep { $_ % 2 == 1 } 0 .. $#digits]) ? 1 : 0;
}
