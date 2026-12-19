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

sub makePositions($M) {
    my @positions;

    for my $x (0 .. $M - 1) {
        for my $y (0 .. $M - 1) {
            for my $z (0 .. $M - 1) {
                push @positions, [$x, $y, $z];
            }
        }
    }

    return @positions;
}

sub printCube($M, $bestQueens) {
    my %queenPositions = map { join(',', @$_) => 1 } @$bestQueens;

    say '[';
    for my $x (0 .. $M - 1) {
        say '    [';
        for my $y (0 .. $M - 1) {
            my @row = map {
                exists $queenPositions{"$x,$y,$_"} ? 1 : 0
            } 0 .. $M - 1;
            say '        [' . join(',', @row) . ']'
                . ($y < $M - 1 ? ',' : '');
        }
        say '    ]' . ($x < $M - 1 ? ',' : '');
    }
    say ']';
}

sub storeAsBits($positions) {
    my @compatiblePositions = map { 0 } @$positions;
    my @compatibleDegrees = (0) x @$positions;

    for my $firstIndex (0 .. $#$positions) {
        for my $secondIndex ($firstIndex + 1 .. $#$positions) {
            unless (areCompatible($positions->[$firstIndex], $positions->[$secondIndex])) {
                next;
            }

            $compatiblePositions[$firstIndex] |= 1 << $secondIndex;
            $compatiblePositions[$secondIndex] |= 1 << $firstIndex;
            $compatibleDegrees[$firstIndex]++;
            $compatibleDegrees[$secondIndex]++;
        }
    }

    return [\@compatiblePositions, \@compatibleDegrees];
}

my $hasBit = sub ($mask, $index) {
    my $bit = 1 << $index;
    return ($mask & $bit) != 0;
};

my ($M) = @ARGV;
my @positions = makePositions($M);
my $allPositions = (@positions == 64 ? -1 : (1 << scalar @positions) - 1);
my $graph = storeAsBits(\@positions);
my @compatiblePositions = @{$graph->[0]};
my @compatibleDegrees = @{$graph->[1]};
my @selectedQueens;
my @bestQueens;
my $bestCount = 0;

my $search;
$search = sub ($candidateMask) {
    if (@selectedQueens > $bestCount) {
        $bestCount = scalar @selectedQueens;
        @bestQueens = @selectedQueens;
    }

    if ($candidateMask == 0) {
        return;
    }

    my (@orderedPositions, @colorBounds);
    my $remainingMask = $candidateMask;
    my $color = 0;

    while ($remainingMask != 0) {
        $color++;
        my $availableMask = $remainingMask;

        while ($availableMask != 0) {
            my ($positionIndex, $highestDegree) = (-1, -1);
            for my $index (0 .. $#positions) {
                if ($hasBit->($availableMask, $index)
                    && $compatibleDegrees[$index] > $highestDegree) {
                    ($positionIndex, $highestDegree) =
                        ($index, $compatibleDegrees[$index]);
                }
            }

            my $positionBit = 1 << $positionIndex;
            push @orderedPositions, $positionIndex;
            push @colorBounds, $color;
            $remainingMask = $remainingMask ^ $positionBit;
            $availableMask = $availableMask & $remainingMask;
            my $notCompatible = $allPositions ^ $compatiblePositions[$positionIndex];
            $availableMask = $availableMask & $notCompatible;
        }
    }

    $remainingMask = $candidateMask;

    for my $orderIndex (reverse 0 .. $#orderedPositions) {
        if (@selectedQueens + $colorBounds[$orderIndex] <= $bestCount) {
            return;
        }

        my $positionIndex = $orderedPositions[$orderIndex];
        my $positionBit = 1 << $positionIndex;
        my $nextMask = $remainingMask & $compatiblePositions[$positionIndex];

        push @selectedQueens, $positions[$positionIndex];
        $search->($nextMask);
        pop @selectedQueens;

        $remainingMask = $remainingMask ^ $positionBit;
    }
};

$search->($allPositions);
printCube($M, \@bestQueens);

