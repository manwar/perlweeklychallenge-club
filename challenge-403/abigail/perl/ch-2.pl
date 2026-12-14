#!/opt/perl/bin/perl

use 5.042;

use strict;
use warnings;
no  warnings 'syntax';

while (my $line = <>) {
    my ($total, $dir) = (0, 1);
    $total += $_ * ($dir *= -1) for $line =~ /[0-9]/g;
    say $total ? "false" : "true";
}

__END__
