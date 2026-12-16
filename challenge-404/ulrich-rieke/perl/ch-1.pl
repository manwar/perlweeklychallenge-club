#!/usr/bin/perl ;
use strict ;
use warnings ;
use feature 'say' ;

say "Enter a word consisting of lowercase English letters only!" ;
my $word = <STDIN> ;
chomp $word ;
$word =~ s/[aeiou]//g ;
if ( $word ) {
   say $word ;
}
else {
   say "\"\"" ;
}
