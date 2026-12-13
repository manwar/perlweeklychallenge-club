
from num2words import num2words
from collections import Counter

## nIntGiven = 5  ## Example 1
## nIntGiven = 33  ## Example 2
## nIntGiven = 12  ## Example 3
## nIntGiven = 204  ## Example 4
nIntGiven = 123  ## Example 5

strNumWords = "".join([num2words(int(charDigit)) for charDigit in list(str(nIntGiven))])

objCount = Counter(strNumWords)

nOddCount = len([nVal for nVal in objCount.values() if nVal % 2 == 1])

print (nOddCount)
