use v6 ;

say "Enter a word with lowercase English letters only!" ;
my $word = $*IN.get ;
my @positions = $word.comb.map( {$_.ord( ) - 96} ) ;
my $len = @positions.elems ;
my $result = False ;
for (0..$len - 1 ) -> $pos {
   if ( ([+] @positions[0 .. $pos]) == [+] @positions[$pos + 1 .. $len - 1]) {
      $result = True ;
      last ;
   }
}
$result.say ;
