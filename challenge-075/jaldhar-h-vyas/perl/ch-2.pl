#!/usr/bin/perl
use 5.40.1;
use warnings;

sub max(@arr) {
    my $highest = '-inf';

    for my $i (@arr) {
        if ($i > $highest) {
            $highest = $i;
        }
    }

    return $highest;
}

sub largestArea(@heights) {
    my @stack;
    my $largestArea = 0;

    for my $index (0 .. scalar @heights) {
        my $height = $index == scalar @heights ? 0 : $heights[$index];

        while (@stack && $heights[$stack[-1]] > $height) {
            my $barHeight = $heights[pop @stack];
            my $leftBoundary = @stack ? $stack[-1] : -1;
            my $width = $index - $leftBoundary - 1;
            $largestArea = max($largestArea, $barHeight * $width);
        }

        if ($index < scalar @heights) {
            push @stack, $index;
        }
    }

    return $largestArea;
}

sub printHistogram(@heights) {
    my $maxHeight = max(@heights);
    my $labelWidth = max(6, length $maxHeight + 1);

    for my $level (reverse 1 .. $maxHeight) {
        my $row = (sprintf '%' . $labelWidth . 'd', $level) . q{ };
        $row .= join q{ }, map { $_ >= $level ? q{#} : q{ } } @heights;
        $row =~ s/\s+$//;
        say $row;
    }

    say q{ } x ($labelWidth - 1), (join q{ }, (q{_} x scalar @heights));
    say q{ } x ($labelWidth + 1), (join q{ }, @heights);
}


my @A = @ARGV;
my @heights = @A;

printHistogram(@heights);
say largestArea(@heights);