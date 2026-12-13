#!perl
use strict;
use warnings FATAL => qw(all);

=prompt
You are given a positive integer.

Write a script to convert each digit in the given integer into its equivalent lowercase English word ('zero' to 'nine') and return count of letters that appear odd number of times.
Example 1

Input: $int = 5
Output: 4

Word: "five"
Each letter (f,i,v,e) appears once, 4 odds.

Example 2

Input: $int = 33
Output: 0

Word: "threethree"
t,t,r: 2 times
e: 4 times

None odd times.

Example 3

Input: $int = 12
Output: 4

Word: "onetwo"
o: 2 times
n,e,t,w: 1 time

4 odds.



Example 4

Input: $int = 204
Output: 7

Word: "twozerofour"

o: 3 times
r: 2 times
t,w,z,e,f,u: 1 time

Example 5

Input: $int = 123
Output: 5

Word: "onetwothree"

o,t: 2 times
e: 3 times
n,w,h,r: 1 time

=cut




use Test2::V0 -no_srand => 1;
is(odd_letters(5), 4, "Example 1");
is(odd_letters(33), 0, "Example 2");
is(odd_letters(12), 4, "Example 3");
is(odd_letters(204), 7, "Example 4");
is(odd_letters(123), 5, "Example 5");
done_testing();

sub odd_letters
{
     my $int = $_[0];
     my %digits;
     @digits{0 .. 9} = qw(zero one two three four five six seven eight nine);
     my @word = map { split(//, $digits{$_}) } split(//, $int);
     my %count;
     $count{$_}++ for @word;
     
     my @output = grep { $count{$_} % 2 == 1 } keys %count;
     return scalar @output || 0;
}
