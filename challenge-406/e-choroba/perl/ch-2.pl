#!/usr/bin/perl
use warnings;
use strict;
use experimental qw( signatures );

use List::Util qw{ sum0 };

sub equal_score($str) {
    my $z = ord('a') - 1;
    my @nums = map ord($_) - $z, split //, $str;
    my $total = sum0(@nums);
    my $running_sum = 0;
    for my $n (@nums) {
        return 1 if $running_sum * 2 == $total;
        $running_sum += $n;
        return if $running_sum * 2 > $total;
    }
    return 1
}

use Test2::V0;
plan(5 + 1);
use if ($] >= 5.036), builtin => qw( true false );
use if ($] <  5.036), constant => {true => 1, false => 0};

is equal_score('aa'), bool(true), 'Example 1';
is equal_score('az'), bool(false), 'Example 2';
is equal_score('fcba'), bool(true), 'Example 3';
is equal_score('aaaa'), bool(true), 'Example 4';
is equal_score('abed'), bool(false), 'Example 5';

is equal_score(""), bool(true), 'Empty';
