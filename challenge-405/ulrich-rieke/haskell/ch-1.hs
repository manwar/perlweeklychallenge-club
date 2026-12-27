module Challenge405
   where

editDistance :: String -> String -> Int
editDistance [] [] = 0
editDistance [] s = length s
editDistance a [] = length a
editDistance (a:as) (b:bs)
   |a == b = editDistance as bs
   |otherwise = 1 + minimum [editDistance as bs , editDistance( a:as ) 
     bs , editDistance as ( b:bs )]

main :: IO ( ) 
main = do
   putStrLn "Enter a source!"
   source <- getLine
   putStrLn "And a target!"
   target <- getLine
   print ( editDistance source target == 1 )
