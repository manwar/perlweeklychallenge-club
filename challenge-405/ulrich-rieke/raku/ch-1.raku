use v6 ;

#the exercise amounts to verifying whether the Levenshtein distance 
#between the source and target string is 1

sub levenshtein( $first is copy , $second is copy ) {
   if ( $first.chars == 0 ) {
      return $second.chars ;
   }
   elsif ( $second.chars == 0 ) {
      return $first.chars ;
   }
   else {
      if ( $first.substr( 0 , 1 ) eq $second.substr( 0 , 1 ) ) {
         return levenshtein( $first.substr( 1 ) , $second.substr( 1 ) ) ;
      }
      else {
         my @lengths ;
         @lengths.push( levenshtein( $first.substr( 1 ) , $second.substr(1 ) )) ;
         @lengths.push( levenshtein( $first , $second.substr( 1 ) ) ) ;
         @lengths.push( levenshtein( $first.substr( 1 ) , $second ) ) ;
         return 1 + @lengths.min ;
      }
   }
}

say "Enter a source string!" ;
my $source = $*IN.get ;
say "Enter a target string!" ;
my $target = $*IN.get ;
say ( levenshtein( $source , $target ) == 1 ) ;

