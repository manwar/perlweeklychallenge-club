#!/usr/bin/env perl
use strict;
use warnings;
use Test::More tests => 4;

sub letters_only_hex{
  my $s = sprintf("%X",shift) =~ tr/10/IO/r;
  $s =~ /\d/ ? '' : $s
}

is letters_only_hex('16'),'IO','Example 1';
is letters_only_hex('10'),'A','Example 2';
is letters_only_hex('2748'),'ABC','Example 3';
is letters_only_hex('4098'),'','Example 4';

