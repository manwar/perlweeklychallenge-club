#!/usr/bin/perl
use 5.40.1;
use warnings;

sub areCompatible($first, $second) {
    my @movingAxes = grep { $_ > 0 } (
        abs($first->[0] - $second->[0]),
        abs($first->[1] - $second->[1]),
        abs($first->[2] - $second->[2])
    );
    my %uniqueAxes = map { $_ => 1 } @movingAxes;

    return !(@movingAxes && keys(%uniqueAxes) == 1);
}

sub makePositions($size) {
    my @positions;

    for my $x (0 .. $size - 1) {
        for my $y (0 .. $size - 1) {
            for my $z (0 .. $size - 1) {
                push @positions, [$x, $y, $z];
            }
        }
    }

    return @positions;
}

sub printCube($size, $bestQueens) {
    my %queenPositions = map { join(',', @$_) => 1 } @$bestQueens;

    say '[';
    for my $x (0 .. $size - 1) {
        say '    [';
        for my $y (0 .. $size - 1) {
            my @row = map {
                exists $queenPositions{"$x,$y,$_"} ? 1 : 0
            } 0 .. $size - 1;
            say '        [' . join(',', @row) . ']'
                . ($y < $size - 1 ? ',' : '');
        }
        say '    ]' . ($x < $size - 1 ? ',' : '');
    }
    say ']';
}

sub storeAsBits($positions, $useBigInt, $bitFor) {
    my @compatiblePositions = map {
        $useBigInt ? Math::BigInt->bzero : 0
    } @$positions;
    my @compatibleDegrees = (0) x @$positions;

    # Store every safe placement as a bit in each position's neighbor mask.
    for my $firstIndex (0 .. $#$positions) {
        for my $secondIndex ($firstIndex + 1 .. $#$positions) {
            next unless areCompatible(
                $positions->[$firstIndex],
                $positions->[$secondIndex]
            );

            if ($useBigInt) {
                $compatiblePositions[$firstIndex]->bior($bitFor->($secondIndex));
                $compatiblePositions[$secondIndex]->bior($bitFor->($firstIndex));
            } else {
                $compatiblePositions[$firstIndex] |= $bitFor->($secondIndex);
                $compatiblePositions[$secondIndex] |= $bitFor->($firstIndex);
            }
            $compatibleDegrees[$firstIndex]++;
            $compatibleDegrees[$secondIndex]++;
        }
    }

    return [\@compatiblePositions, \@compatibleDegrees];
}

sub MAIN($size) {
    die "Cube size must be a positive integer.\n"
        unless $size =~ /\A[1-9]\d*\z/;

    my @positions = makePositions($size);
    my $useBigInt = @positions > 64;
    my $bitFor = sub ($index) {
        return $useBigInt
            ? Math::BigInt->bone->blsft($index)
            : 1 << $index;
    };
    my $allPositions = $useBigInt
        ? Math::BigInt->bone->blsft(scalar @positions)->bdec
        : (@positions == 64 ? -1 : (1 << scalar @positions) - 1);
    my $graph = storeAsBits(\@positions, $useBigInt, $bitFor);
    my @compatiblePositions = @{$graph->[0]};
    my @compatibleDegrees = @{$graph->[1]};
    my @selectedQueens;
    my @bestQueens;
    my $bestCount = 0;

    my $isZero = sub ($mask) {
        return $useBigInt ? $mask->is_zero : $mask == 0;
    };
    my $maskCopy = sub ($mask) {
        return $useBigInt ? $mask->copy : $mask;
    };
    my $maskAnd = sub ($first, $second) {
        return $useBigInt
            ? $first->copy->band($second)
            : $first & $second;
    };
    my $maskXor = sub ($first, $second) {
        return $useBigInt
            ? $first->copy->bxor($second)
            : $first ^ $second;
    };
    my $hasBit = sub ($mask, $index) {
        my $bit = $bitFor->($index);
        return $useBigInt
            ? !$mask->copy->band($bit)->is_zero
            : ($mask & $bit) != 0;
    };

    my $search;
    $search = sub ($candidateMask) {
        if (@selectedQueens > $bestCount) {
            $bestCount = scalar @selectedQueens;
            @bestQueens = @selectedQueens;
        }
        return if $isZero->($candidateMask);

        my (@orderedPositions, @colorBounds);
        my $remainingMask = $maskCopy->($candidateMask);
        my $color = 0;

        # Greedy coloring bounds the size of any compatible subset still available.
        while (!$isZero->($remainingMask)) {
            $color++;
            my $availableMask = $maskCopy->($remainingMask);

            while (!$isZero->($availableMask)) {
                my ($positionIndex, $highestDegree) = (-1, -1);
                for my $index (0 .. $#positions) {
                    if ($hasBit->($availableMask, $index)
                        && $compatibleDegrees[$index] > $highestDegree) {
                        ($positionIndex, $highestDegree) =
                            ($index, $compatibleDegrees[$index]);
                    }
                }

                my $positionBit = $bitFor->($positionIndex);
                push @orderedPositions, $positionIndex;
                push @colorBounds, $color;
                $remainingMask = $maskXor->($remainingMask, $positionBit);
                $availableMask = $maskAnd->($availableMask, $remainingMask);
                my $notCompatible = $maskXor->(
                    $allPositions,
                    $compatiblePositions[$positionIndex]
                );
                $availableMask = $maskAnd->($availableMask, $notCompatible);
            }
        }

        $remainingMask = $maskCopy->($candidateMask);

        # Visit higher color bounds first and discard branches that cannot improve.
        for my $orderIndex (reverse 0 .. $#orderedPositions) {
            return if @selectedQueens + $colorBounds[$orderIndex] <= $bestCount;

            my $positionIndex = $orderedPositions[$orderIndex];
            my $positionBit = $bitFor->($positionIndex);
            my $nextMask = $maskAnd->(
                $remainingMask,
                $compatiblePositions[$positionIndex]
            );

            push @selectedQueens, $positions[$positionIndex];
            $search->($nextMask);
            pop @selectedQueens;

            # Remove this position so later branches do not select it again.
            $remainingMask = $maskXor->($remainingMask, $positionBit);
        }
    };

    $search->($allPositions);
    printCube($size, \@bestQueens);
}

MAIN(@ARGV);
