circular_string_rotations :: [char] -> [[num]] -> [char]
circular_string_rotations str dirs = drop shift str ++ take shift str
                                     where
				     n = #str
				     net = foldl step 0 dirs
				     shift = ((net mod n) + n) mod n
				     step acc [0,a] = acc + a
				     step acc [1,a] = acc - a

