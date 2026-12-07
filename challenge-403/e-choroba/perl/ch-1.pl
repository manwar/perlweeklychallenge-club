#!/usr/bin/perl
use warnings;
use strict;
use experimental qw( signatures );

my %DIGIT2WORD = do {
    my $i = 0;
    map { $i++ => $_ } qw( zero one two three four five six seven eight nine )
};

sub odd_letters($int) {
    my %freq;
    $freq{$_} ^= 1 for split //, $int =~ s/(.)/$DIGIT2WORD{$1}/gr;
    return grep $_, values %freq
}

use Test::More tests => 5 + 1;

is odd_letters(5), 4, 'Example 1';
is odd_letters(33), 0, 'Example 2';
is odd_letters(12), 4, 'Example 3';
is odd_letters(204), 7, 'Example 4';
is odd_letters(123), 5, 'Example 5';

is odd_letters(6789), 7, 'Remaining digits';
