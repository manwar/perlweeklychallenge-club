#!/usr/bin/env python3

def levenshtein( first , second):
   if len( second ) == 0:
      return len( first )
   elif len( first ) == 0:
      return len( second )
   else:
      if first[0:1] == second[0:1]:
         return levenshtein( first[1::] , second[1::] )
      else:
         lengths = []
         lengths.append( levenshtein( first[1::] , second[1::] ))
         lengths.append( levenshtein( first , second[1::] ))
         lengths.append( levenshtein(first[1::] , second)) ;
         return 1 + min(lengths) 

source = input( "Enter a source string!\n" ) 
target = input ( "Enter a target string!\n" )
print( levenshtein( source , target ) == 1 )
