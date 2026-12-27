#!/usr/bin/raku

sub largestArea(@heights) {
    my @stack;
    my $largestArea = 0;

    for 0 .. @heights.elems -> $index {
        my $height = $index == @heights.elems ?? 0 !! @heights[$index];

        while @stack && @heights[@stack[*-1]] > $height {
            my $barHeight = @heights[@stack.pop];
            my $leftBoundary = @stack ?? @stack[*-1] !! -1;
            my $width = $index - $leftBoundary - 1;
            $largestArea = max($largestArea, $barHeight * $width);
        }

        if $index < @heights.elems {
            @stack.push($index);
        }
    }

    return $largestArea;
}

sub printHistogram(@heights) {
    my $maxHeight = @heights.max;
    my $labelWidth = (6, $maxHeight.chars + 1).max;

    for reverse 1 .. $maxHeight -> $level {
        my $row = $level.fmt("%{$labelWidth}d") ~ q{ };
        $row ~= @heights.map({ $_ >= $level ?? q{#} !! q{ } }).join(q{ });
        $row ~~ s/\s+$//;
        say $row;
    }

    say q{ } x ($labelWidth - 1), (q{_} xx @heights.elems).join(q{ });
    say q{ } x ($labelWidth + 1), @heights.join(q{ });
}

sub MAIN (
    *@A
) {
    my @heights = @A».Int;

    printHistogram(@heights);
    say largestArea(@heights);
}