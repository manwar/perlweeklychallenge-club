#!/usr/bin/perl
use warnings;
use strict;
use experimental qw( signatures );

use List::MoreUtils qw{ part };
use List::Util qw{ sum0 };

sub balanced_number($num) {
    my $i = 0;
    my @sums = map sum0(@$_), part { $i ^= 1 } 0, 0, split //, $num;
    return $sums[0] == $sums[1]
}

use Test2::V0;
plan(5 + 2);
use if ($] >= 5.036), builtin => qw( true false );
use if ($] <  5.036), constant => {true => 1, false => 0};

is balanced_number('11'), bool(true), 'Example 1';
is balanced_number('4202'), bool(true), 'Example 2';
is balanced_number('25'), bool(false), 'Example 3';
is balanced_number('937186'), bool(false), 'Example 4';
is balanced_number('998877'), bool(true), 'Example 5';

is balanced_number('0'), bool(true), 'Zero';
is balanced_number('1'), bool(false), 'Non-zero single digit';
