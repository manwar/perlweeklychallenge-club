#!/usr/bin/perl
use warnings;
use strict;
use experimental qw( signatures );

my $i = 0;
my %KEYS = map { $_ => $i++ } split //, 'qwertyuiopasdfghjklzxcvbnm';

sub total_distance($str) {
    my $pos = 0;
    my $distance = 0;
    for my $char (split //, $str) {
        $distance += abs($pos - $KEYS{$char});
        $pos = $KEYS{$char};
    }
    return $distance
}

use Test::More tests => 5;

is total_distance('top'), 9, 'Example 1';
is total_distance('reed'), 14, 'Example 2';
is total_distance('zap'), 29, 'Example 3';
is total_distance('qqq'), 0, 'Example 4';
is total_distance('wer'), 3, 'Example 5';
