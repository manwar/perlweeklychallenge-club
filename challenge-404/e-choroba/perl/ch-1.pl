#!/usr/bin/perl
use warnings;
use strict;
use experimental qw( signatures );

sub vowel_extractor($str) {
    $str =~ tr/aeiou//dr
}

use Test::More tests => 5;

is vowel_extractor('algorithm'), 'lgrthm', 'Example 1';
is vowel_extractor('uoiea'), "", 'Example 2';
is vowel_extractor('rhythms'), 'rhythms', 'Example 3';
is vowel_extractor('baaabaa'), 'bb', 'Example 4';
is vowel_extractor('z'), 'z', 'Example 5';
