#!/usr/bin/perl
use strict;
use warnings;

sub balanced {

    my @a = split //, $_[0];
    my @sum = (0, 0);

    $sum[$_ % 2] += $a[$_] for 0 .. $#a;

    return $sum[0] == $sum[1];
}

# Tests

my $num;

# Example 1
$num = "11";
print balanced($num) ? "true\n" : "false\n"; # Output: true

# Example 2
$num = "4202";
print balanced($num) ? "true\n" : "false\n"; # Output: true

# Example 3
$num = "25";
print balanced($num) ? "true\n" : "false\n"; # Output: false

# Example 4
$num = "937186";
print balanced($num) ? "true\n" : "false\n"; # Output: false

# Example 5
$num = "998877";
print balanced($num) ? "true\n" : "false\n"; # Output: true
