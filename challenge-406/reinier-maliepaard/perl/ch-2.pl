#!/usr/bin/perl
use strict;
use warnings;

sub equal_score {
    my ($str) = @_;

    die "Invalid input\n" unless $str =~ /\A[a-z]+\z/;

    my @letters = split //, $str;

    my $left  = 0;
    my $right = 0;

    # Initially, all letters belong to the right part:
    $right += ord($_) - 96 for @letters;

    # We stop before moving the last letter (so scalar(@letters) - 2),
    # because the right part must contain at least one letter.
    for my $i (0 .. scalar(@letters) - 2) { # or: for my $i (0 .. $#letters - 1) {

        # Calculate the numerical value of the current letter.
        my $value = ord($letters[$i]) - 96;

        # Move the current letter from right to left.
        $left  += $value;
        $right -= $value;

        return "true" if $left == $right;
    }

    return "false";
}

# Tests

my $str;

# Example 1
$str = "aa";
print equal_score($str), "\n"; # Output: true

# Example 2
$str = "az";
print equal_score($str), "\n"; # Output: false

# Example 3
$str = "fcba";
print equal_score($str), "\n"; # Output: true

# Example 4
$str = "aaaa";
print equal_score($str), "\n"; # Output: true

# Example 5
$str = "abed";
print equal_score($str), "\n"; # Output: false
