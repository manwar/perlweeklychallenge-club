#!/usr/bin/raku

sub areCompatible($first, $second) {
    my @movingAxes = (
        ($first[0] - $second[0]).abs,
        ($first[1] - $second[1]).abs,
        ($first[2] - $second[2]).abs
    ).grep(* > 0);

    return !(@movingAxes.elems && @movingAxes.unique.elems == 1);
}

sub makePositions($M) {
    my @positions;

    for 0 ..^ $M -> $x {
        for 0..^ $M -> $y {
            for 0 ..^ $M -> $z {
                @positions.push([$x, $y, $z]);
            }
        }
    }

    return @positions;
}

sub print($M, @bestQueens) {
    my %queenPositions;
    for @bestQueens -> $queen {
        %queenPositions{$queen.join(',')} = True;
    }

    say '[';
    for 0 ..^ $M -> $x {
        say '    [';
        for 0 ..^ $M -> $y {
            my @row = (0 ..^ $M).map({
                %queenPositions{"$x,$y,$_"}:exists ?? 1 !! 0
            });
            say '        [',
                 @row.join(q{,}), q{]},  ($y < $M - 1 ?? q{,} !! q{});
        }
        say '    ]' ~ ($x < $M - 1 ?? q{,} !! q{});
    }
    say ']';
}

sub storeAsBits(@positions) {
    my @compatiblePositions = 0 xx @positions.elems;
    my @compatibleDegrees = 0 xx @positions.elems;

    for 0 .. @positions.end -> $firstIndex {
        for $firstIndex + 1 .. @positions.end -> $secondIndex {
            unless areCompatible(@positions[$firstIndex], @positions[$secondIndex] ) {
                next;
            }

            @compatiblePositions[$firstIndex] =
                @compatiblePositions[$firstIndex] +| (1 +< $secondIndex);
            @compatiblePositions[$secondIndex] =
                @compatiblePositions[$secondIndex] +| (1 +< $firstIndex);
            @compatibleDegrees[$firstIndex]++;
            @compatibleDegrees[$secondIndex]++;
        }
    }

    return [@compatiblePositions, @compatibleDegrees];
}

sub MAIN (
    Int $M
) {
    my @positions = makePositions($M);

    my $allPositions = (1 +< @positions.elems) - 1;
    my @selectedQueens;
    my @bestQueens;
    my $bestCount = 0;
    my (@compatiblePositions, @compatibleDegrees) := storeAsBits(@positions);

    sub search($candidateMask) {
        if @selectedQueens.elems > $bestCount {
            $bestCount = @selectedQueens.elems;
            @bestQueens = @selectedQueens;
        }
        if $candidateMask == 0 {
            return;
        }

        my @orderedPositions;
        my @colorBounds;
        my $remainingMask = $candidateMask;
        my $color = 0;

        while $remainingMask {
            $color++;
            my $availableMask = $remainingMask;

            while $availableMask {
                my $positionIndex = -1;
                my $highestDegree = -1;
                for 0 .. @positions.end -> $index {
                    if $availableMask +& (1 +< $index)
                        && @compatibleDegrees[$index] > $highestDegree {
                        $positionIndex = $index;
                        $highestDegree = @compatibleDegrees[$index];
                    }
                }

                my $positionBit = 1 +< $positionIndex;
                @orderedPositions.push($positionIndex);
                @colorBounds.push($color);
                $remainingMask = $remainingMask +^ $positionBit;
                $availableMask = $availableMask +& $remainingMask;
                $availableMask = $availableMask +& (
                    $allPositions +^ @compatiblePositions[$positionIndex]
                );
            }
        }

        $remainingMask = $candidateMask;

        for reverse 0 ..^ @orderedPositions.elems -> $orderIndex {
            if @selectedQueens.elems + @colorBounds[$orderIndex] <= $bestCount {
                return;
            }

            my $positionIndex = @orderedPositions[$orderIndex];
            my $positionBit = 1 +< $positionIndex;
            my $nextMask = $remainingMask +& @compatiblePositions[$positionIndex];

            @selectedQueens.push(@positions[$positionIndex]);
            search($nextMask);
            @selectedQueens.pop;

            $remainingMask = $remainingMask +^ $positionBit;
        }
    }

    search($allPositions);

    print($M, @bestQueens);
}
