#!/usr/bin/env perl
use strict;
use warnings;
use Test::More tests => 5;

sub vowel_extractor{
  $_[0] =~ s/[aeiou]//gri;
}

is vowel_extractor('algorithm'),'lgrthm','Example 1';
is vowel_extractor('uoiea'),'','Example 2';
is vowel_extractor('rhythms'),'rhythms','Example 3';
is vowel_extractor('baaabaa'),'bb','Example 4';
is vowel_extractor('z'),'z','Example 5';

