
## strInput = "algorithm"  ## Example 1
## strInput = "uoiea"  ## Example 2
## strInput = "rhythms"  ## Example 3
## strInput = "baaabaa"  ## Example 4
strInput = "z"  ## Example 5

arrVowel = ["a", "e", "i", "o", "u"]

strOutput = "".join([charLoop for charLoop in strInput if charLoop not in arrVowel])

print (strOutput)
