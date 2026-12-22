
import sys

## Example 1
## strSource = "ab"
## strTarget = "acb"

## Example 2
## strSource = "1203"
## strTarget = "1213"

## Example 3
## strSource = "a"
## strTarget = ""

## Example 4
## strSource = "cab"
## strTarget = "ad"

## Example 5
strSource = "abc"
strTarget = "abc"

if strSource == strTarget:
    print (False)
    sys.exit()

bValid = False

nSourceLen = len(strSource)
nTargetLen = len(strTarget)

if nTargetLen < nSourceLen:
    strSource, strTarget = strTarget, strSource

nSourceLen = len(strSource)
nTargetLen = len(strTarget)

if nSourceLen == nTargetLen:
    for nIndx in range(nSourceLen):
        strTemp = strSource[:nIndx] + strTarget[nIndx] + strSource[nIndx + 1:]
        if strTemp == strTarget:
            bValid = True
            break
elif abs(nSourceLen - nTargetLen) == 1:
    for nIndx in range(nTargetLen):
        strTemp = strTarget[:nIndx] + strTarget[nIndx + 1:]
        if strTemp == strSource:
            bValid = True
            break

print (bValid)
    