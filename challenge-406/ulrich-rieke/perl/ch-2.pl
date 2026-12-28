#!/usr/bin/perl ;
use strict ;
use warnings ;
use feature 'say' ;
use List::Util qw ( sum ) ;

say "Enter a word with English lowercase letters only!" ;
my $word = <STDIN> ;
chomp $word ;
my @positions = map { ord( $_) - 96 } split( // , $word ) ;
my $len = scalar( @positions ) ;
my $result = "false" ;
for my $pos( 0..$len - 1 ) {
   if ( (sum( @positions[0..$pos] )) == sum ( @positions[$pos + 1 .. 
            $len - 1] ) ) {
      $result = "true" ;
      last ;
   }
}
say $result ;
