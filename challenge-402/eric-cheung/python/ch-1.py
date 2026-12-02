
## strExprGiven = "16"  ## Example 1
## strExprGiven = "10"  ## Example 2
## strExprGiven = "2748"  ## Example 3
strExprGiven = "4098"  ## Example 4

strOrigHex = "{0:x}".format(int(strExprGiven)).upper()
strReplaceHex = strOrigHex.translate(str.maketrans({"0": "O", "1": "I"}))

arrAllow = ["A", "B", "C", "D", "E", "F", "I", "O"]

print ("" if len(set(strReplaceHex) - set(arrAllow)) > 0 else strReplaceHex)
