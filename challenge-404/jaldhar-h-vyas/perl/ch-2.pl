#!/usr/bin/perl
use 5.40.1;
use warnings;

my ($str) = @ARGV;
my %layout;
for my ($index, $char) (indexed split //, 'qwertyuiopasdfghjklzxcvbnm') {
    $layout{$char} = $index;
}
my $current = 0;
my $totalDistance = 0;

for my $char (split //, $str) {
    my $next = $layout{$char};
    $totalDistance += abs($next - $current);
    $current = $next;
}

say $totalDistance;
