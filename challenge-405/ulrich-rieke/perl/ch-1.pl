#!/usr/bin/perl ;
use strict ;
use warnings ;
use feature 'say' ;
use List::Util qw ( min ) ;
#check whether the Levenshtein distance of 2 strings is one 
sub levenshtein {
   my $first = shift ;
   my $second = shift ;
   if ( length( $first ) == 0 ) {
      return length( $second ) ;
   }
   elsif ( length( $second ) == 0 ) {
      return length( $first ) ;
   }
   else {
      if ( substr( $first , 0 , 1 ) eq substr( $second , 0 , 1 ) ) {
         return levenshtein( substr( $first , 1 ) , substr( $second , 1 )) ;
      }
      else {
         my @lengths ;
         push( @lengths , levenshtein( $first , substr( $second , 1 ))) ;
         push( @lengths , levenshtein( substr( $first , 1 ) , $second )) ;
         push( @lengths , levenshtein( substr( $first , 1 ) , substr( 
                     $second , 1 ))) ;
         return 1 + min( @lengths ) ;
      }
   }
}
   
say "Enter a source string!" ;
my $source = <STDIN> ;
chomp $source ;
say "Enter a target string!" ;
my $target = <STDIN> ;
chomp $target ;
if ( levenshtein( $source, $target ) == 1 ) {
   say "true" ;
}
else {
   say "false" ;
}
