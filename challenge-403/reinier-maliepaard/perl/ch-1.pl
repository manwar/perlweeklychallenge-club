#!/usr/bin/perl
use strict;
use warnings;

sub odd_letter_count {
    my ($number) = @_;

    my @words = qw(zero one two three four five six seven eight nine);
    my %count;

    $count{$_}++ for map { split //, $words[$_] } split //, $number;

    return scalar grep { $_ % 2 } values %count;
}

# Tests

my $int;

# Example 1
$int = 5;
print odd_letter_count($int), "\n"; # Output: 4

# Example 2
$int = 33;
print odd_letter_count($int), "\n"; # Output: 0

# Example 3
$int = 12;
print odd_letter_count($int), "\n"; # Output: 4

# Example 4
$int = 204;
print odd_letter_count($int), "\n"; # Output: 7

# Example 5
$int = 123;
print odd_letter_count($int), "\n"; # Output: 5
