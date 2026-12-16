use v6 ;

say "Enter a word with lowercase English letters only!" ;
my $word = $*IN.get ;
my $keyboard = "qwertyuiopasdfghjklzxcvbnm" ;
my @distances ;
for $word.comb -> $letter {
   @distances.push( $keyboard.index( $letter )) ;
}
my $total = @distances[0] ;
for (0..@distances.elems - 2) -> $pos {
   $total += (@distances[$pos] - @distances[$pos + 1]).abs ;
}
say $total ;
