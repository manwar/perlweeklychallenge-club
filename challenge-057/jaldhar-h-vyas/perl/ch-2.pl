#!/usr/bin/perl
use 5.40.1;
use warnings;

my @words = @ARGV;
my @prefixes;

for my $word (@words) {
    my $shortestPrefix;

    for my $prefixLength (1 .. length $word) {
        my $prefix = substr $word, 0, $prefixLength;
        if ((scalar grep { /^$prefix/ } @words) == 1) {
            $shortestPrefix = $prefix;
            last;
        }
    }

    push @prefixes, $shortestPrefix;
}

say q{[ }, (join q{, }, map { "\"$_\"" } @prefixes), q{ ]};
