#!perl
use strict;
use warnings FATAL => qw(all);

=prompt
You are given a string representing a decimal integer >= 1 without leading zeros.

Write a script that to convert the given string into its uppercase hexadecimal representation. Replace every digit '0' with the letter 'O', also replace every digit '1' with the letter 'I'. The resulting string should only contain characters: 'A', 'B', 'C', 'D', 'E', 'F', 'I', and 'O'.
Example 1

Input: $expr = "16"
Output: "IO"

Example 2

Input: $expr = "10"
Output: "A"

Example 3

Input: $expr = "2748"
Output: "ABC"

Example 4

Input: $expr = "4098"
Output: ""

Hex equivalent: 1002 => IOO2
Mostly valid characters (1, 0, 0), but fails because of a single '2'.

Example 5

Input: $expr = "68719476735"
Output: "FFFFFFFFF"

=cut



use Test2::V0 -no_srand => 1;

is(letters_only_hex(16), 'IO', 'Example 1');
is(letters_only_hex(10), 'A', 'Example 2');
is(letters_only_hex(2748), 'ABC', 'Example 3');
is(letters_only_hex(4098), '', 'Example 4');
is(letters_only_hex(68719476735), 'FFFFFFFFF', 'Example 5');
done_testing();

sub letters_only_hex
{
     my $int = $_[0];
     my $hex = sprintf("%X", $int);
     $hex =~ tr/1/I/;
     $hex =~ tr/0/O/;
     return $hex =~ /[^ABCDEFIO]/ ? '' : $hex;
}
