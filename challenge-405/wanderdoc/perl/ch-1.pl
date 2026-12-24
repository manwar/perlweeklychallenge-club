#!perl
use strict;
use warnings FATAL => qw(all);

=prompt
you are given two strings, $source and $target.

Write a script if you can transform $source into $target using exactly one of the following operations.

Insert: add one character into $source to form $target
Delete: Remove one character from $source to form $target
Replace: Change one character in $source to a different character to form $target

Example 1

Input: $source = "ab"
       $target = "acb"
Output: true

Insert 'c' in 'ab'.

Example 2

Input: $source = "1203"
       $target = "1213"
Output: true

Replace '0' with '1' in '1203'.

Example 3

Input: $source = "a"
       $target = ""
Output: true

Delete 'a' from 'a'.

Example 4

Input: $source = "cab"
       $target = "ad"
Output: false

Requires more than one edit.

Example 5

Input: $source = "abc"
       $target = "abc"
Output: false

Zero edits needed.
=cut

use Text::Levenshtein qw(distance);
use Test2::V0 -no_srand => 1;



is(single_character_delta("ab", "acb"), 1, "Example 1");
is(single_character_delta("1203", "1213"), 1, "Example 2");
is(single_character_delta("a", ""), 1, "Example 3");
is(single_character_delta("cab", "ad"),  0, "Example 5");
is(single_character_delta("abc", "abc"), 0, "Example 5");
done_testing();


sub single_character_delta
{
     my ($source, $target) = @_;
     return distance($source, $target) == 1 ? 1 : 0;
}
