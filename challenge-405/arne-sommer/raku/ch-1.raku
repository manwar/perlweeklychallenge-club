#! /usr/bin/env raku

multi MAIN ($source, $target where $source.chars == $target.chars, :v(:$verbose))
{
  my $edits = 0;

  for ^$source.chars -> $k
  {
    next if $source.substr($k, 1) eq $target.substr($k, 1);
    $edits++;
    say ":replace '{ $source.substr($k, 1) }' with '{ $target.substr($k, 1) }' at index $k" if $verbose;
  }

   say ":the strings are identical" if $edits == 0 && $verbose;

   say $edits == 1 ?? 'true' !! 'false';
}

multi MAIN ($source, $target where abs($source.chars - $target.chars) == 1, :v(:$verbose))
{
  my $edits = 0;
  my $long  = $source.chars > $target.chars ?? $source !! $target;
  my $short = $source.chars > $target.chars ?? $target !! $source;

  my $k = 0;
  $k++ while $k < $short.chars && $long.substr($k, 1) eq $short.substr($k, 1);

  $edits = $long.substr($k + 1) eq $short.substr($k) ?? 1 !! 2;

  if $verbose
  {
    say $source.chars > $target.chars
      ?? ":delete '{ $long.substr($k, 1) }' at index $k"
      !! ":insert '{ $long.substr($k, 1) }' at index $k";
  }

  say $edits == 1 ?? 'true' !! 'false';
}

multi MAIN ($source, $target where abs($source.chars - $target.chars) > 1, :v(:$verbose))
{
  say ":the strings are too different in length" if $verbose;
  say 'false';
}
