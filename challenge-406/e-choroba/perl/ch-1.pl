#!/usr/bin/perl
use warnings;
use strict;
use experimental qw( signatures );

sub abbreviation_magic($str) {
    my $l = length $str;
    return $str if 3 > $l;
    return substr($str, 0, 1) . ($l - 2) . substr $str, -1
}

use Test::More tests => 5 + 3;

is abbreviation_magic('dig'), 'd1g', 'Example 1';
is abbreviation_magic('internationalization'), 'i18n', 'Example 2';
is abbreviation_magic('weekly'), 'w4y', 'Example 3';
is abbreviation_magic('perl'), 'p2l', 'Example 4';
is abbreviation_magic('challenge'), 'c7e', 'Example 5';

is abbreviation_magic(""), "", 'Empty';
is abbreviation_magic('a'), 'a', '1 char';
is abbreviation_magic('ab'), 'ab', '2 chars';
