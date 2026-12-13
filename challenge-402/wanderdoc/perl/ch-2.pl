#!perl
use strict;
use warnings FATAL => qw(all);

=prompt
You are given a string containing lowercase English letters and directions array in the form [direction, amount]. The direction 0 is left shift and direction 1 is right shift.

Write a script to apply the sequence of left and right rotations to the given string and return the final string.
Example 1

Input: $str = "hello"
       @directions = ([1, 3], [0, 3])
Output: "hello"

Operation 1: [1,3]
Right 1: "ohell"
Right 2: "lohel"
Right 3: "llohe"

Operation 2: [0, 3]
Left 1: "lohel"
Left 2: "ohell"
Left 3: "hello"

Example 2

Input: $str = "abcd"
       @directions = ([1, 6])
Output: "cdab"

Example 3

Input: $str = "coding"
       @directions = ([0, 4], [1, 2])
Output: "dingco"

Example 4

Input: $str = "planet"
       @directions = ([0, 11], [1, 4], [0, 2])
Output: "netpla"

Example 5

Input: $str = "z"
       @directions = ([0, 5], [1, 9])
Output: "z"

=cut


use Test2::V0 -no_srand => 1;
is(string_rotations("hello", [[1, 3], [0, 3]]), "hello", "Example 1");
is(string_rotations("abcd", [[1, 6]]), "cdab", "Example 2");
is(string_rotations("coding", [[0, 4], [1, 2]]), "dingco", "Example 3");
is(string_rotations("planet", [[0, 11], [1, 4], [0, 2]]), "netpla", "Example 4");
is(string_rotations("z", [[0, 5], [1, 9]]), "z", "Example 5");

done_testing();


sub string_rotations
{
     my $str = $_[0];
     my $length = length($str);
     return $str if $length < 2;

     my @directions = @{$_[1]};
     my $final_direction = 0;
     for my $dir ( @directions )
     {
          if ( $dir->[0] == 0 ) # left shift
          {
               $final_direction -= $dir->[1];
          }

          elsif ( $dir->[0] == 1 ) # rotate right
          {
               $final_direction += $dir->[1];
          }
     }
     my $sign = $final_direction <=> 0;
     my $steps = abs($final_direction);
     return $str if $steps == $length;

     if ( $steps > $length )
     {
          $steps = $steps - 
               int($steps/$length) * $length;
     }


     if ( $sign < 0 )
     {
          return substr($str, $steps, $length - $steps)  
               . substr($str, 0, $steps);
     }
     elsif ($sign > 0 )
     {
          return substr($str, -$steps) 
               . substr($str, 0, $length - $steps);
     }

     return $str;
}
