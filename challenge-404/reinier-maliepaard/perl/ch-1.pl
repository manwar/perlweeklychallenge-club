#!/usr/bin/perl
use strict;
use warnings;

sub vowel_extractor {

    my ($s) = @_;
    $s =~ tr/aeiou//d;
    return $s;
}

# Tests

my $str;

# Example 1
$str = "algorithm";
print vowel_extractor($str), "\n"; # Output: "lgrthm"

# Example 2

$str = "uoiea";
print vowel_extractor($str), "\n"; # Output: ""

# Example 3

$str = "rhythms";
print vowel_extractor($str), "\n"; # Output: "rhythms"

# Example 4

$str = "baaabaa";
print vowel_extractor($str), "\n"; # Output: "bb"

# Example 5

$str = "z";
print vowel_extractor($str), "\n"; # Output: "z"
