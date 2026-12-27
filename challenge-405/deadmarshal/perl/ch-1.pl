#!/usr/bin/env perl
use strict;
use warnings;
use Test::More tests => 5;

sub single_character_delta{
  my ($t,$s) = sort {length $a <=> length $b} @_;
  my $d = length($s) - length($t);
  my $x = $s ^ $t;
  return ($x =~ tr/\0//c) == 1 unless $d;
  $x =~ /^\0*/;
  $d == 1 && substr($s,$+[0]+1) eq substr($t,$+[0])
}

is single_character_delta('ab','acb'),1,'Example 1';
is single_character_delta('1203','1213'),1,'Example 2';
is single_character_delta('a',''),1,'Example 3';
is single_character_delta('cab','ad'),'','Example 4';
is single_character_delta('abc','abc'),'','Example 5';

