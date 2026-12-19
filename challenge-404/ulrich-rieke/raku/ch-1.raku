use v6 ;

say "Enter a word consisting of lowercase English letters only!" ;
my $word = $*IN.get ;
$word ~~ s:g/<[aeiou]>// ;
if ( $word ) {
   say $word ;
}
else {
   say "\"\"" ;
}
