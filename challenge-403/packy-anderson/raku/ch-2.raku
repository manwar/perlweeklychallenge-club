#!/usr/bin/env raku
use v6;

sub balancedNumber($num) {
  my @sum;
  for 0..$num.chars-1 -> $i {
    @sum[$i % 2] += $num.substr($i..$i);
  }
  @sum[0] == @sum[1] ?? 'true' !! 'false';
}

sub solution($num) {
  say qq/Input: \$num = "$num"/;
  say 'Output: ' ~ balancedNumber($num);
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
