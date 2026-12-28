#!/usr/bin/perl
use strict;
use warnings;

sub abbreviation_magic {
    my ($str) = @_;
    die "Invalid input\n" unless $str =~ /\A[a-z]+\z/;

    my $len = length($str);

    return $str if $len <= 2;

    return substr($str, 0, 1) . ($len - 2) . substr($str, -1);
}

# Tests

my $str;

# Example 1
$str = "dig";
print abbreviation_magic($str), "\n"; # Output: d1g

# Example 2
$str = "internationalization";
print abbreviation_magic($str), "\n"; # Output: i18n

# Example 3
$str = "weekly";
print abbreviation_magic($str), "\n"; # Output: w4y

# Example 4
$str = "perl";
print abbreviation_magic($str), "\n"; # Output: p2l

# Example 5
$str = "challenge";
print abbreviation_magic($str), "\n"; # Output: c7e
