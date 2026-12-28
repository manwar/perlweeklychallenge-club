module Challenge406
   where

solution :: String -> String
solution str = if l <= 2 then str else [head str] ++ ( show ( l - 2 ) ) ++ 
   [last str]
      where
         l :: Int
         l = length str

main :: IO ( )
main = do
   putStrLn "Enter a word with lowercase English letters only!"
   word <- getLine
   print $ solution word
