use v6 ;

sub all_in( $firstword , $secondword ) {
   for $secondword.comb -> $letter {
      if ( not ( $firstword.contains( $letter ) ) ) {
         return False ;
      }
   }
   return True ;
}

sub matches( $word ) {
   my @numberwords = ("zero" , "one" , "two" , "three" , "four" , 
         "five" , "six" , "seven" , "eight" , "nine" ) ;
   my @selected = @numberwords.grep( {all_in( $_ , $word)} ) ;
   return @selected ;
}

sub removeLetters( $total is copy , $part ) {
   if ( $total ~~ /$part/ ) {
      $total ~~ s/$part// ;
   }
   else {
      for $part.comb -> $letter {
         $total ~~ s/$letter// ;
      }
   }
   return $total ;
}

say "Enter a number string!" ;
my $number = $*IN.get ;
my %uniques = 'w' => "two" , 'u' => "four" , 'x' => "six" , 'g' => "eight" ,
   'z' => "zero" ;
my %vals = "zero" => 0 , "one" => 1 , "two" => 2 , "three" => 3 , 
   "four" => 4 , "five" => 5 , "six" => 6 , "seven" => 7 , "eight" => 8 ,
   "nine" => 9 ;
my @numbers ;
for %uniques.keys -> $k {
   if ( $number ~~ /$k/ ) {
      my $howmany = 0 ;
      for (0..$number.chars - 1 ) -> $pos {
         if ( $number.substr( $pos , 1 ) eq $k ) {
            $howmany++ ;
         }
      }
      my $term = %uniques{$k} ;
      my $val = %vals{$term} ;
      for ( 0..$howmany - 1 ) {
         @numbers.push( $val ) ;
         $number = removeLetters( $number , $term ) ;
      }
   }
}
while ( $number.chars > 0 ) {
   my $howmany = 1 ;
   my @sels = matches( $number.substr( 0 , $howmany )) ;
   while ( @sels.elems > 1 ) {
      $howmany++ ;
      @sels = matches( $number.substr( 0 , $howmany ) ) ;
   }
   @numbers.push( %vals{ @sels[0] } ) ;
   $number = removeLetters( $number , @sels[0] ) ;
}
@numbers .= sort( {$^a <=> $^b} ) ;
my $output = @numbers.join( '' ) ;
say $output ;
