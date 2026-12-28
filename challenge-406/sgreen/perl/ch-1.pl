#!/usr/bin/env perl

use strict;
use warnings;
use utf8::all;
use feature "say";
use experimental "signatures";

sub main ($str) {
    my $abbr =
      length($str) > 2
      ? substr( $str, 0, 1 ) . ( length($str) - 2 ) . substr( $str, -1 )
      : $str;
    say $abbr;
}

main(@ARGV);
