use v6 ;

say "Enter a word with lowercase English letters only!" ;
my $word = $*IN.get ;
my $l = $word.chars ;
if ( $l <= 2 ) {
   say $word ;
}
else {
   my $in_between = ($l - 2).Str ;
   say ($word.substr( 0 , 1 ) ~ $in_between ~ $word.substr( $l - 1 , 1 )) ;
}
