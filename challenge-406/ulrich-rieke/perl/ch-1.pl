#!/usr/bin/perl ;
use strict ;
use warnings ;
use feature 'say' ;

say "Enter a word with lowercase English letters only!" ;
my $word = <STDIN> ;
chomp $word ;
my $l = length( $word ) ;
if ( $l <= 2 ) {
   say $word ;
}
else {
   my $in_between = $l - 2 ;
   say ( substr( $word , 0 , 1 ) . $in_between . substr( $word , $l - 1 , 1 )) ;
}
