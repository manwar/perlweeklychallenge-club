#!/usr/bin/perl ;
use strict ;
use warnings ;
use feature 'say' ;

say "Enter a word with lowercase English letters only!" ;
my $word = <STDIN> ;
chomp $word ;
my $keyboard = "qwertyuiopasdfghjklzxcvbnm" ;
my @distances ;
for my $letter( split( // , $word ) ) {
   push( @distances , index( $keyboard , $letter ) ) ;
}
my $total = $distances[0] ;
for my $pos ( 0..scalar( @distances ) - 2 ) {
   $total += abs( $distances[$pos] - $distances[$pos + 1] ) ;
}
say $total ;
