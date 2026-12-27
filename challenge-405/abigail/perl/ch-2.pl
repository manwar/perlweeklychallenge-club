#!/opt/perl/bin/perl

use 5.042;

use strict;
use warnings;
no  warnings 'syntax';

while (my $line = <>) {
    my $total = 0;
    my $cur_l = 0;
    my $prev  = " ";
    for my $ch ($line =~ /./g) {
       $cur_l  = $ch eq $prev ? $cur_l + 1 : 1;
       $total += $cur_l;
       $prev   = $ch;
    }
    say $total;
}

__END__
