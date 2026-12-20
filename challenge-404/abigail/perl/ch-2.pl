#!/opt/perl/bin/perl

use 5.042;

use strict;
use warnings;
no  warnings 'syntax';

my %index = do {my $i = 0; map {$_ => $i ++}
                           split // => "qwertyuiopasdfghjklzxcvbnm"};

while (my $line = <>) {
    my ($pindex, $distance) = 0;
    for my $ch ($line =~ /[a-z]/g) {
        $distance += abs ($index {$ch} - $pindex);
        $pindex    = $index {$ch};
    }
    say $distance;
}

__END__
