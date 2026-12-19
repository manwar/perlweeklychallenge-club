module Challenge404
   where

vowels :: [Char]
vowels = "aeiou"

solution :: String -> String
solution = filter ( flip notElem vowels ) 

main :: IO ( )
main = do
   putStrLn "Enter a word consisting of lowercase English words only!"
   word <- getLine
   print $ solution word
