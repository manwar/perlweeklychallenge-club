
## Example 1
## strGiven = "hello"
## arrDir = [[1, 3], [0, 3]]

## Example 2
## strGiven = "abcd"
## arrDir = [[1, 6]]

## Example 3
## strGiven = "coding"
## arrDir = [[0, 4], [1, 2]]

## Example 4
## strGiven = "planet"
## arrDir = [[0, 11], [1, 4], [0, 2]]

## Example 5
## strGiven = "z"
## arrDir = [[0, 5], [1, 9]]

## Example 6
strGiven = "jubilee"
arrDir = [[0, 12], [1, 3], [0, 9]]

nLen = len(strGiven)
strNew = strGiven

if nLen > 1:
    for arrLoop in arrDir:
        ## Rem: arrLoop[0]
        ## 0: Left Shift
        ## 1: Right Shift

        ## Rem: nShift
        ## +ve: Left Shift
        ## -ve: Right Shift
        nShift = (1 if arrLoop[0] == 0 else -1) * (arrLoop[1] % nLen)
        strNew = strNew[nShift:] + strNew[:nShift]

print (strNew)
