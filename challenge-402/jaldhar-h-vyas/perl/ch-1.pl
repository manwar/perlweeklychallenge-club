#!/usr/bin/perl
use 5.40.1;
use warnings;

my ($expr) = @ARGV;

my $output = sprintf('%X', $expr);
$output =~ tr/10/IO/;
say 0+(scalar grep {/\d/} $output) ? q{} : $output;
