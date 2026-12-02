#!/usr/bin/env perl
use v5.44;

sub circularStringRotations($str, @directions) {
  my @shifts;
  my $count = 1;
  my @chars = split //, $str;
  while (my $op = shift @directions) {
    my ($dir, $times) = @$op;
    push @shifts, "\nOperation $count: [$dir,$times]";
    if ($dir == 0) { # rotate left
      for my $i (1 .. $times) {
        @chars = (splice(@chars,1), $chars[0]);
        push @shifts, "Left $i: " . join("", @chars);
      }
    }
    else { # rotate right
      for my $i (1 .. $times) {
        @chars = ($chars[-1], splice(@chars,0,-1));
        push @shifts, "Right $i: " . join("", @chars);
      }
    }
    $count++;
  }
  join("", @chars), \@shifts
}

sub solution($str, $directions) {
  say qq/Input: \$str = "$str"/;
  my @dir = map { '[' . join(', ', @$_) . ']' } @$directions;
  say '       @directions = (' .  join(', ', @dir) . ')';
  my ($out, $shifts) = circularStringRotations($str, @$directions);
  say qq/Output: "$out"/;
  say join("\n", @$shifts);
}

say "Example 1";
solution("hello", [[1, 3], [0, 3]]);

say "\nExample 2";
solution("abcd", [[1, 6], ]);

say "\nExample 3";
solution("coding", [[0, 4], [1, 2]]);

say "\nExample 4";
solution("planet", [[0, 11], [1, 4], [0, 2]]);

say "\nExample 5";
solution("z", [[0, 5], [1, 9]]);

say "\nExample 6";
solution("jubilee", [[0, 12], [1, 3], [0, 9]]);