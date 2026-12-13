letters_only_hex :: [char] -> [char]
letters_only_hex s = "", if or [c >= '2' & c <= '9' | c <- h]
                   = map conv h, otherwise
		     where
		     h = tohex (numval s)

conv :: char -> char
conv '1' = 'I'
conv '0' = 'O'
conv c   = c

tohex :: num -> [char]
tohex n = "0", if n = 0
        = '-' : tohex(-n), if n < 0
	= go n, otherwise
	  where
	  go 0 = ""
	  go n = go (n div 16) ++ [digits ! (n mod 16)]
	  digits = "0123456789ABCDEF"

