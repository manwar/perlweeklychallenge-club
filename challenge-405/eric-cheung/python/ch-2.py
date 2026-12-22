
## strInput = "zzzz"  ## Example 1
## strInput = "abcd"  ## Example 2
## strInput = "xxyyxx"  ## Example 3
## strInput = "bbbabbb"  ## Example 4
strInput = "m"  ## Example 5

funcGetCount = lambda strTxt: len(strTxt) * (len(strTxt) + 1) // 2

strTemp = ""
arrSplit = []

for nIndx, strElem in enumerate(strInput):
    if nIndx == 0:
        strTemp = strInput[0]
        continue

    if strElem == strTemp[-1]:
        strTemp = strTemp + strElem
    else:
        arrSplit.append(strTemp)
        strTemp = strElem

arrSplit.append(strTemp)

## print (arrSplit)

arrOutput = [funcGetCount(strLoop) for strLoop in arrSplit]

print (sum(arrOutput))
