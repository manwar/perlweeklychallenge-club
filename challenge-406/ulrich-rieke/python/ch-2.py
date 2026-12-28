#!/usr/bin/env python3

word = input( "Enter a word with lowercase English letters only!\n" )
numbers = [ord( c ) - 96 for c in word]
l = len( numbers )
result = "false"
for i in range( 1 , l ):
   headsum = sum(numbers[0:i:1])
   tailsum = sum(numbers[i:l:1])
   if headsum == tailsum:
      result = "true"
      break
print( result )   
