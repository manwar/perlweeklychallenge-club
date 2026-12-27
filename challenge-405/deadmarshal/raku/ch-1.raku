#!/usr/bin/env raku
use Test;
plan 5;

sub single-character-delta(Str $a, Str $b --> Bool) {
  my ($t,$s) = ($a,$b).sort(*.chars);
  my $d = $s.chars - $t.chars;
  return ($s.comb Zne $t.comb).sum == 1 unless $d;
  my $i = ($s.comb Zeq $t.comb).first(!*,:k) // $t.chars;
  $d == 1 && $s.substr($i+1) eq $t.substr($i)
}

ok single-character-delta('ab','acb'),'Example 1';
ok single-character-delta('1203', '1213'),'Example 2';
ok single-character-delta('a',''),'Example 3';
nok single-character-delta('cab','ad'),'Example 4';
nok single-character-delta('abc','abc'),'Example 5';

