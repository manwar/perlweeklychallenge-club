#!/usr/bin/raku
use SVG;

sub MAIN(
    *@args
) {
    my $svg = svg => [
        :width(100),
        :height(100),
    ];

    for @args -> $arg {
        my @coords = $arg.split(',');
        if @coords.elems == 4 {
            my $line = line => [
                :x1(@coords[0]),
                :y1(@coords[1]),
                :x2(@coords[2]),
                :y2(@coords[3]),
                :style("stroke: blue; stroke-width: 1; fill: blue"),
            ];
            $svg.<svg>.push($line);

        } elsif @coords.elems == 2 {
            my $circle = circle => [
                :cx(@coords[0]),
                :cy(@coords[1]),
                :r(2),
                :style("fill: orange"),
            ];
            $svg.<svg>.push($circle);
        }
    }

    my $file = open('ch-1.svg', :w);
    $file.say(SVG.serialize($svg));
    $file.close;
}