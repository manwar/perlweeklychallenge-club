#!/usr/bin/perl
use warnings;
use strict;
use experimental qw( signatures );

sub single_character_delta($source, $target) {
    ($source, $target) = ($target, $source) if length $target < length $source;

    return length $target if "" eq $source && 1 >= length $target;

    return if abs(length($target) - length($source)) > 1;

    for my $i (0 .. length($target) - 1) {
        if (substr($source, $i, 1) ne substr($target, $i, 1)) {
            return substr($source, $i) eq substr($target, $i + 1)     # Insert.
                || substr($source, $i + 1) eq substr($target, $i + 1) # Replace.
        }
    }
    return  # Same.
}

use Text::Levenshtein qw{ distance };

sub single_character_delta_levenshtein($source, $target) {
    1 == distance($source, $target)
}

use if ($] >= 5.036), builtin => qw( true false );
use if ($] <  5.036), constant => {true => 1, false => 0};

use Test2::V0 '-no_srand';
use Sub::Util qw{ subname };
plan (5 * 2);

for my $scd (*single_character_delta{CODE},
             *single_character_delta_levenshtein{CODE}
) {
    is $scd->('ab', 'acb'), bool(true), subname($scd) . ' Example 1';
    is $scd->('1203', '1213'), bool(true), subname($scd) . ' Example 2';
    is $scd->('a', ''), bool(true), subname($scd) . ' Example 3';
    is $scd->('cab', 'ad'), bool(false), subname($scd) . ' Example 4';
    is $scd->('abc', 'abc'), bool(false), subname($scd) . ' Example 5';
}
