#!/usr/bin/perl
use 5.40.1;
use warnings;
use utf8;
use English;
use SVG;

sub max {
    my @arr = @_;
    my $highest = '-inf';
    for my $i (@arr) {
        if ($i > $highest) {
            $highest = $i;
        }
    }

    return $highest;
}

sub min {
    my @arr = @_;
    my $lowest = 'inf';
    for my $i (@arr) {
        if ($i < $lowest) {
            $lowest = $i;
        }
    }

    return $lowest;
}

sub sum(@arr) {
    my $total;

    for my $n (@arr) {
        $total += $n;
    }

    return $total;
}

sub bestFit(@coords) {
    my $N = scalar @coords;
    my @x = map { $_->[0] } @coords;
    my $minX = min(@x);
    my $maxX = max(@x);
    my $Σx = sum(@x);
    my $Σy = sum(map { $_->[1] } @coords);
    my $Σxx = sum(map { $_->[0] * $_->[0] } @coords);
    my $Σxy = sum(map { $_->[0] * $_->[1] } @coords);
    my $m = ($N * $Σxy - $Σx * $Σy) / ($N * $Σxx - $Σx * $Σx);
    my $b = ($Σy - $m * $Σx) / $N;

    return (
        [ $minX, $m * $minX + $b ],
        [ $maxX, $m * $maxX + $b ],
    );
}

my $svg = SVG->new( width => 400, height => 400);
my @coords = map { [ split /,/ ] } @ARGV;

for my $coord (@coords) {
    $svg->circle(cx => $coord->[0], cy => $coord->[1], r => 2,
        style => {
            fill => 'orange'
        }
    );
}

my ($start, $end) = bestFit(@coords);

$svg->line(
    x1 => $start->[0], y1 => $start->[1],
    x2 => $end->[0], y2 => $end->[1],
    style => {
        stroke         => 'blue',
        'stroke-width'  => 1,
        fill            => 'blue'
    }
);

open my $file, '>', 'ch-2.svg' or die "$OS_ERROR\n";
say $file $svg->xmlify;
close $file;