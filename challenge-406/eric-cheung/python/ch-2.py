
GetScore = (lambda strFunc: sum([ord(charLoop) - 96 for charLoop in list(strFunc)]))

## strInput = "aa"  ## Example 1
## strInput = "az"  ## Example 2
## strInput = "fcba"  ## Example 3
## strInput = "aaaa"  ## Example 4
strInput = "abed"  ## Example 5

bFlag = False
for nIndx in range(1, len(strInput)):
    strLoop_L = strInput[:nIndx]
    strLoop_R = strInput[nIndx:]
    if GetScore(strLoop_L) == GetScore(strLoop_R):
        bFlag = True
        break

print (bFlag)
