#!/usr/bin/env python3

word = input( "Enter a word with English lowercase letters only!\n" )
l = len( word )
if l <= 2:
   print( word )
else:
   output = word[0:1] + str( l - 2 ) 
   output += word[-1] 
   print( output )
