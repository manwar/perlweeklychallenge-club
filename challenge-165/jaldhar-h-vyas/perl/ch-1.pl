#!/usr/bin/perl
use 5.40.1;
use warnings;
use English;
use SVG;

my $svg = SVG->new( width => 100, height => 100);

for my $arg (@ARGV) {
    my @coords = split/,/, $arg;
    if (scalar @coords == 4) {
        $svg->line(
            x1 => $coords[0], y1 => $coords[1],
            x2 => $coords[2], y2 => $coords[3],
            style => {
                 stroke         => 'blue',
                'stroke-width'  => 1,
                fill            => 'blue'
            }
        );
    } elsif (scalar @coords == 2) {
        $svg->circle(cx => $coords[0], cy => $coords[1], r => 2,
            style => {
                fill => 'orange'
            }
        );
    }
}

open my $file, '>', 'ch-1.svg' or die "$OS_ERROR\n";
say $file $svg->xmlify;
close $file;