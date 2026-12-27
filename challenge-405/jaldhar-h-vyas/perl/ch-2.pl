#!/usr/bin/perl
use 5.40.1;

my ($str) = @ARGV;

my $length = length $str;
my $count = 0;

for my $i (1 .. $length) {
    for my $start (0 .. $length - $i) {
        my $substring = substr $str, $start, $i;
        my $firstChar = substr $substring, 0, 1;
        if ($substring =~ /^ ${firstChar}+ $/x) {
            $count++;
        }
    }
}

say $count;
