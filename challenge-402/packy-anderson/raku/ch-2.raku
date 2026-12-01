#!/usr/bin/env raku
use v6;

sub circularStringRotations($str, @directions) {
  my @shifts;
  my $count = 1;
  my @chars = $str.comb;
  while @directions.shift -> ($dir, $times) {
    @shifts.push("\nOperation $count: [$dir,$times]");
    if ($dir == 0) { # rotate left
      for 1 .. $times -> $i {
        @shifts.push("Left $i: " ~ @chars.=rotate(1).join);
      }
    }
    else { # rotate right
      for 1 .. $times -> $i {
        @shifts.push("Right $i: " ~ @chars.=rotate(-1).join);
      }
    }
    $count++;
  }
  @chars.join, @shifts
}

sub solution($str, @directions) {
  say qq/Input: \$str = "$str"/;
  my @dir = @directions.map({ '[' ~ $_.join(', ') ~ ']' });
  say '       @directions = (' ~  @dir.join(', ') ~ ')';
  my ($out, $shifts) = circularStringRotations($str, @directions);
  say qq/Output: "$out"/;
  say $shifts.join("\n");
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
