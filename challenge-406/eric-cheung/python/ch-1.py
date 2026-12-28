
## strInput = "dig"  ## Example 1
## strInput = "internationalization"  ## Example 2
## strInput = "weekly"  ## Example 3
## strInput = "perl"  ## Example 4
strInput = "challenge"  ## Example 5

strAbbrv = (strInput[0] + str(len(strInput) - 2) + strInput[-1] if len(strInput) > 2 else strInput)

print (strAbbrv)
