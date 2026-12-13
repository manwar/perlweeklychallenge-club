#!/usr/bin/env perl
use strict;
use warnings;
use List::Util qw(sum0);
use Test::More tests => 5;

sub count_letters{
  my %h;
  $h{$_}++ foreach(split '',$_[0]);
  grep {$_ & 1} values %h
}

sub odd_letters{
  my %h = (0 => 'zero',
	   1 => 'one',
	   2 => 'two',
	   3 => 'three',
	   4 => 'four',
	   5 => 'five',
	   6 => 'six',
	   7 => 'seven',
	   8 => 'eight',
	   9 => 'nine');
  my $str = join '',map {$h{$_}} split '',$_[0];
  count_letters($str)
}

is odd_letters(5),4,'Example 1';
is odd_letters(33),0,'Example 2';
is odd_letters(12),4,'Example 3';
is odd_letters(204),7,'Example 4';
is odd_letters(123),5,'Example 5';

