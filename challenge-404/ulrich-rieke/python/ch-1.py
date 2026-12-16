#!/usr/bin/env python3

word = input("Enter a word consisting of lowercase English words only!\n")
vowels = "aeiou"
selected = [letter for letter in word if letter not in vowels]
word = ''.join( selected )
if len( word ) > 0:
   print( word )
else:
   print( "\"\"" )
