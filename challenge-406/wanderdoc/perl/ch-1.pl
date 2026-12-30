#!perl
use strict;
use warnings FATAL => qw(all);

=prompt
You are given a string of lowercase English letters.

Write a script to create abbreviation of the given string using the expression: first_char + str(length - 2) + last_char when the string size is > 2 otherwise keep it as is.
Example 1

Input: $str = "dig"
Output: "d1g"

Example 2

Input: $str = "internationalization"
Output: "i18n"

Example 3

Input: $str = "weekly"
Output: "w4y"

Example 4

Input: $str = "perl"
Output: "p2l"

Example 5

Input: $str = "challenge"
Output: "c7e"
=cut



use Test2::V0 -no_srand => 1;



is(abbreviation("dig"), "d1g", 'Example 1');
is(abbreviation("internationalization"), "i18n", 'Example 2');
is(abbreviation("weekly"), "w4y", 'Example 3');
is(abbreviation("perl"), "p2l", 'Example 4');
is(abbreviation("challenge"), "c7e", 'Example 5');
done_testing();



sub abbreviation
{
     my $str = $_[0];
     my $length = length($str);
     return $str if $length < 3;
     return substr($str, 0, 1) . ($length - 2) . substr($str, -1, 1);
}
