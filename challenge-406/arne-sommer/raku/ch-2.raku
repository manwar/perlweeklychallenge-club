#! /usr/bin/env raku

unit sub MAIN ($str where $str ~~ /^ <[a..z]> + $/,
               :v(:$verbose));

my @score = $str.comb.map({ .ord - 'a'.ord + 1 });
my $total = @score.sum;
my $found = False;
my $left  = 0;

if $total %% 2
{
  my $target = $total / 2;
  
  for ^@score.end -> $i
  {
    $left += @score.shift;

    say ": i = $i: left '{ $str.substr(0, $i+1) }' = $left, right '{ $str.substr($i+1) }' = {$total - $left}" if $verbose;

    if $left >= $target
    {
      $found = $left == $target;
      last;
    }
  }
}
elsif $verbose
{
  say ": total score $total is odd";
}

say $found ?? 'true' !! 'false';