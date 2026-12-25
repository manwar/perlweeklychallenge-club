#!/usr/bin/raku
use SVG;

sub bestFit(@coords) {
    my $N = @coords.elems;
    my @x = @coords.map({ @$_[0] })».Int;
    my $minX = @x.min;
    my $maxX = @x.max;
    my $Σx = @x.sum;
    my $Σy = @coords.map({ @$_[1] }).sum;
    my $Σxx = @coords.map({ @$_[0]² }).sum;
    my $Σxy = @coords.map({ @$_[0] * @$_[1] }).sum;
    my $m = ($N * $Σxy - $Σx * $Σy) / ($N * $Σxx - $Σx * $Σx);
    my $b = ($Σy - $m * $Σx) / $N;

    return (
        ( $minX, $m * $minX + $b ),
        ( $maxX, $m * $maxX + $b ),
    );
}

sub MAIN(
    *@args
) {
    my $svg = svg => [
        :width(400),
        :height(400),
    ];
    my @coords = @args.map({ [.split(/\,/)] });

    for @coords -> $coord {
        my $circle = circle => [
            :cx(@$coord[0]),
            :cy(@$coord[1]),
            :r(2),
            :style("fill: orange"),
        ];
        $svg.<svg>.push($circle);
    }

    my ($start, $end) = bestFit(@coords);
    my $line = line => [
        :x1(@$start[0]),
        :y1(@$start[1]),
        :x2(@$end[0]),
        :y2(@$end[1]),
        :style("stroke: blue; stroke-width: 1; fill: blue"),
    ];
    $svg.<svg>.push($line);

    my $file = open('ch-2.svg', :w);
    $file.say(SVG.serialize($svg));
    $file.close;
}