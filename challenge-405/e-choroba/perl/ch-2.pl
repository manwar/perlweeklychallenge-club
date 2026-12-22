#!/usr/bin/perl
use warnings;
use strict;
use experimental qw( signatures );

sub substring_counter($str) {
    my $tally = length $str;
    for my $length (1 .. length($str) - 1) {
        ++$tally while $str =~ /(.)(?=\1{$length})/g;
    }
    return $tally
}

use Test::More tests => 5 + 1;

is substring_counter('zzzz'), 10, 'Example 1';
is substring_counter('abcd'), 4, 'Example 2';
is substring_counter('xxyyxx'), 9, 'Example 3';
is substring_counter('bbbabbb'), 13, 'Example 4';
is substring_counter('m'), 1, 'Example 5';

is substring_counter(""), 0, 'Empty';
