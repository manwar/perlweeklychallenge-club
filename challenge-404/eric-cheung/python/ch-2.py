
## strInput = "top"  ## Example 1
## strInput = "reed"  ## Example 2
## strInput = "zap"  ## Example 3
## strInput = "qqq"  ## Example 4
strInput = "wer"  ## Example 5

arrCharPos = ["q", "w", "e", "r", "t", "y", "u", "i", "o", "p", "a", "s", "d", "f", "g", "h", "j", "k", "l", "z", "x", "c", "v", "b", "n", "m"]

arrCostDist = [abs(arrCharPos.index(charLoop) - (0 if nIndx == 0 else arrCharPos.index(strInput[nIndx - 1]))) for nIndx, charLoop in enumerate(strInput)]

print (sum(arrCostDist))
