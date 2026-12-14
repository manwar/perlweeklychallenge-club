#!/opt/perl/bin/perl

use 5.042;

use strict;
use warnings;
no  warnings 'syntax';

#
# English names for single digit numbers, with duplicate letters removed.
#
my @words = map {[split //]} qw [zero one two thr four five six svn eight ie];

foreach (<>) {
    my %letters;
    map {$letters {$_} ++ for @{$words [$_]}} /[0-9]/g;
    say scalar grep {$_ % 2} values %letters;
}

__END__
