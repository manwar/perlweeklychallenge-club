#!/usr/bin/env perl
use strict;
use warnings;
use List::Util qw(sum0);
use Test::More tests => 5;

sub balanced_number{
  my $t = 0;
  $t = $_ - $t for split '',$_[0];
  !$t
}

is balanced_number('11'),1,'Example 1';
is balanced_number('4202'),1,'Example 2';
is balanced_number('25'),'','Example 3';
is balanced_number('937186'),'','Example 4';
is balanced_number('998877'),1,'Example 5';

