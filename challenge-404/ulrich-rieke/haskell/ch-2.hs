module Challenge404_2
   where
import Data.Maybe ( fromJust ) 
import Data.List ( (!!) )

keyboard :: [( Char , Int)]
keyboard = zip "qwertyuiopasdfghjklzxcvbnm" [0 , 1 ..]

solution :: String -> Int
solution str = 
   let indices = map (\l -> fromJust $ lookup l keyboard ) str
   in head indices + sum [abs ( indices !! i - (indices !! (i + 1))) | 
      i <- [0..length indices - 2]]

main :: IO ( )
main = do
   putStrLn "Enter a word with lowercase English letters only!"
   word <- getLine
   print $ solution word
   
