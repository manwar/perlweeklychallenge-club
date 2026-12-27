use v6 ;

sub condition( $word is copy ) {
   my %frequencies ;
   for $word.comb -> $letter {
      %frequencies{$letter}++ ;
   }
   return %frequencies.keys.elems == 1 ;
}

say "Enter a word with lowercase English letters only!" ;
my $word = $*IN.get ;
my $total = $word.chars ;
my $len = $word.chars ;
for (2..$len) -> $l {
   for (0..$len - $l) -> $start {
      if ( condition( $word.substr( $start , $l ) ) ) {
         $total++ ;
      }
   }
}
say $total ;
