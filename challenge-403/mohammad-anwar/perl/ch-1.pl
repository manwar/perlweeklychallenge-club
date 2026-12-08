#!/usr/bin/env perl

use v5.38;
use Test::More;

my @examples = (
    { in => 5,   out => 4 },
    { in => 33,  out => 0 },
    { in => 12,  out => 4 },
    { in => 204, out => 7 },
    { in => 123, out => 5 },
);

is odd_letter_count($_->{in}), $_->{out} foreach @examples;

done_testing;

sub odd_letter_count($int) {
    my @words = qw(zero one two three four five six seven eight nine);
    my $text  = join '', map { $words[$_] } split //, $int;

    my %freq;
    $freq{$_}++ for split //, $text;

    return scalar grep { $_ % 2 == 1 } values %freq;
}
