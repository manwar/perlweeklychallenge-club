#!/usr/bin/env python3

def condition( word ):
   uniques = set( word )
   return len( uniques ) == 1

word = input( "Enter a word with lowercase English letters only!\n" )
total = len( word ) 
mylength = total
for l in range( 2 , mylength + 1):
   for start in range( 0 , mylength - l + 1 ):
      if condition( word[start:start + l]  ):
         total += 1
print( total )         
