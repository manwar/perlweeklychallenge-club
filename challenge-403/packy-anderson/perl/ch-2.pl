#!/usr/bin/env perl
use v5.44;

sub balancedNumber($num) {
  my @sum;
  for my $i ( 0 .. length($num)-1 ) {
    $sum[$i % 2] += substr($num, $i, 1);
  }
  $sum[0] == $sum[1] ? 'true' : 'false';
}

sub solution($num) {
  say qq/Input: \$num = "$num"/;
  say 'Output: ' . balancedNumber($num);
}

say "Example 1";
solution("11");

say "\nExample 2";
solution("4202");

say "\nExample 3";
solution("25");

say "\nExample 4";
solution("937186");

say "\nExample 5";
solution("998877");
