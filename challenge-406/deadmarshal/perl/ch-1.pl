#!/usr/bin/env perl
use strict;
use warnings;
use Test::More tests => 5;

sub abbreviation_magic{
  my $n = length($_[0]);
  return $_[0] if $n < 2;
  substr($_[0],0,1) . ($n-2) . substr($_[0],-1,1)
}

is abbreviation_magic('dig'),'d1g','Example 1';
is abbreviation_magic('internationalization'),'i18n','Example 2';
is abbreviation_magic('weekly'),'w4y','Example 3';
is abbreviation_magic('perl'),'p2l','Example 4';
is abbreviation_magic('challenge'),'c7e','Example 5';

