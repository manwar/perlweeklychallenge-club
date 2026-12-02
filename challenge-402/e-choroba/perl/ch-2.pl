#!/usr/bin/perl
use warnings;
use strict;
use experimental qw( signatures );

sub circular_string_rotations($str, @directions) {
    my $size = 0;
    for my $direction (@directions) {
        $size += $direction->[1] * (-1, 1)[ $direction->[0] ];
    }
    my $length = length $str;
    $size %= $length;
    substr $str,
           $size > 0 ? 0 : $size,
           0,
           substr $str,
           $size > 0 ? $length - $size : $size,
           $size > 0 ? $length : $length - $size,
           "";
    return $str
}

use Test::More tests => 6;

is circular_string_rotations('hello', [1, 3], [0, 3]), 'hello', 'Example 1';
is circular_string_rotations('abcd', [1, 6]), 'cdab', 'Example 2';
is circular_string_rotations('coding', [0, 4], [1, 2]), 'dingco', 'Example 3';
is circular_string_rotations('planet', [0, 11], [1, 4], [0, 2]), 'netpla',
    'Example 4';
is circular_string_rotations('z', [0, 5], [1, 9]), 'z', 'Example 5';
is circular_string_rotations('jubilee', [0, 12], [1, 3], [0, 9]), 'leejubi',
    'Example 6';
