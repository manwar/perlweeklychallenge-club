module Challenge405_2
   where
import qualified Data.Set as S

condition :: String -> Bool
condition str = length uniques == 1
   where
      uniques :: [Char]
      uniques = S.toList $ S.fromList str

solution :: String -> Int
solution str = length str + (length $ filter condition substrings)
   where
      l          :: Int
      l          = length str
      substrings :: [String]
      substrings = [take i $ drop j str | i <- [2..l] , j <- [0..l - i]]

main :: IO ( )
main = do
   putStrLn "Enter a word consisting of English lowercase letters only!"
   word <- getLine
   print $ solution word 
