#!/usr/bin/perl ;
use strict ;
use warnings ;
use feature 'say' ;

sub condition {
   my $word = shift ;
   my %frequencies ;
   for my $letter( split( // , $word ) ) {
      $frequencies{$letter}++ ;
   }
   if ( scalar( keys( %frequencies ) ) == 1 ) {
      return 1 ;
   }
   else {
      return 0 ;
   }
}

say "Enter a word consisting of lowercase English letters only!" ;
my $word = <STDIN> ;
chomp $word ;
my $total = length( $word ) ;
my $len = $total ;
for my $l( 2..$len ) {
   for my $start( 0..$len - $l) {
      if ( condition( substr( $word , $start , $l ) ) ) {
         $total++ ;
      }
   }
}
say $total ;
