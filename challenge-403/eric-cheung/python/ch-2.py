
## strNumGiven = "11"  ## Example 1
## strNumGiven = "4202"  ## Example 2
## strNumGiven = "25"  ## Example 3
## strNumGiven = "937186"  ## Example 4
strNumGiven = "998877"  ## Example 5

nLen = len(strNumGiven)
nOddIndxSum = sum([int(strNumGiven[nIndx]) for nIndx in range(1, nLen, 2)])
nEvenIndxSum = sum([int(strNumGiven[nIndx]) for nIndx in range(0, nLen, 2)])

print (nOddIndxSum == nEvenIndxSum)
