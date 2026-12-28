module Challenge405
   where
import Data.Char ( ord ) 
import Data.List ( any ) 
solution :: String -> Bool
solution str = any (\p -> fst p == snd p ) [(sum $ take i positions ,
   sum $ drop i positions ) | i <- [1..length positions - 1]]
      where
         positions :: [Int]
         positions = map (\c -> ord c - 96 ) str

main :: IO ( )
main = do 
   putStrLn "Enter a word with lowercase English letters only!"
   word <- getLine
   print $ solution word 
         
