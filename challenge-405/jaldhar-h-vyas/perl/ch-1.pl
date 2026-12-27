#!/usr/bin/perl
use 5.40.1;
use feature qw/ switch /;
no warnings qw/ deprecated::smartmatch /;

sub canTransform($source, $target) {
    my $sourceLength = length $source;
    my $targetLength = length $target;

    if (abs($sourceLength - $targetLength) > 1) {
        return false;
    }

    my $op = $sourceLength <=> $targetLength;

    for my $i (0 .. $sourceLength - 1) {
        my $before = substr $source, 0, $i;

        given ($op) {
            when (-1) {
                my $trial = $source;
                substr($trial, $i, 0, substr($target, $i, 1));

                if ($trial eq $target) {
                    return true;
                }
            }
            when (0) {
                if (substr($source, $i, 1) ne substr($target, $i, 1)) {
                    substr($source, $i, 1) = substr $target, $i, 1;

                    if ($source eq $target) {
                        return true;
                    }
                }
            }
            when (1) {
                my $trial = $source;
                substr($trial, $i, 1) = q{};

                if ($trial eq $target) {
                    return true;
                }
            }
        }
    }

    return false;
}

my ($source, $target) = @ARGV;

say canTransform($source, $target) ? 'true' : 'false';
