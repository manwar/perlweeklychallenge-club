#!/opt/perl/bin/perl

use 5.042;

use strict;
use warnings;
no  warnings 'syntax';

say sprintf ("%X" => $_) =~ y/10/IO/r =~ s/.*\d.*//r for <>;

__END__
