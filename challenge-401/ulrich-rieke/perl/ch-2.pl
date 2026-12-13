#!/usr/bin/perl ;
use strict ;
use warnings ;
use feature 'say' ;
use List::Util qw ( all ) ;

sub matches {
   my $word = shift ;
   my @numberwords = ("zero" , "one" , "two" , "three" , "four" ,
         "five" , "six" , "seven" , "eight" , "nine" ) ;
   my @selected ;
   for my $w ( @numberwords ) {
      if ( all { $w =~ /$_/ } split( // , $word ) ) {
         push( @selected , $w ) ;
      }
   }
   return @selected ;
}

sub removeLetters {
   my $total = shift ;
   my $part = shift ;
   if ( $total =~ /$part/ ) {
      $total =~ s/$part// ;
   }
   else {
      for my $letter( split( // , $part ) ) {
         $total =~ s/$letter// ;
      }
   }
   return $total ;
}

say "Enter a number string!" ;
my $numberstring = <STDIN> ;
chomp $numberstring ;
my %uniques = (
      "w" => "two",
      "u" => "four" , 
      "x" => "six" , 
      "g" => "eight" , 
      "z" => "zero" ,  
      ) ;
my @numbers ;
my %vals = (
      "zero" => 0 , 
      "one" => 1 , 
      "two" => 2 , 
      "three" => 3 , 
      "four" => 4 , 
      "five" => 5 , 
      "six" => 6 ,
      "seven" => 7 , 
      "eight" => 8 ,
      "nine" => 9 , 
      ) ;
for my $k( keys( %uniques ) ) {
   my $val = $uniques{$k} ;
   while ( $numberstring =~ /$val/ ) {
      push( @numbers , $vals{ $val } ) ;
      $numberstring = removeLetters( $numberstring , $val ) ;
   }
}
while ( length( $numberstring ) > 0 ) {
   my $howmany = 1 ;
   my @sels = matches( substr( $numberstring , 0 , $howmany ) ) ;
   while ( scalar( @sels ) > 1 ) {
      $howmany++ ;
      @sels = matches( substr( $numberstring , 0 , $howmany )) ;
   }
   push( @numbers , $vals{$sels[0]} ) ;
   $numberstring = removeLetters( $numberstring , $sels[0] ) ;
}
my @sorted = sort { $a <=> $b } @numbers ;
say join( '' , @sorted ) ;
