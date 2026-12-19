#!/usr/bin/env python3

keyboard = "qwertyuiopasdfghjklzxcvbnm"
word = input( "Enter a word with lowercase English letters only!\n" )
positions = [keyboard.find( c ) for c in word]
total = positions[0] 
for i in range(0 , len(positions) - 1):
   total += abs( positions[i] - positions[i + 1] )
print( total )   
