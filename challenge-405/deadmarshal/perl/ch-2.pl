#!/usr/bin/env perl
use strict;
use warnings;
use Test::More tests => 5;

sub substring_counter{
  my ($s) = @_;
  my $sum = 0;
  while($s =~ /((.)\2*)/g){
    my $n = length $1;
    $sum += $n * ($n+1) / 2
  }
  $sum
}

is substring_counter('zzzz'),10,'Example 1';
is substring_counter('abcd'),4,'Example 2';
is substring_counter('xxyyxx'),9,'Example 3';
is substring_counter('bbbabbb'),13,'Example 4';
is substring_counter('m'),1,'Example 5';

