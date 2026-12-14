#!/opt/homebrew/bin/lua

local words = {"zero", "one", "two", "thr",   "four",
               "five", "six", "svn", "eight", "ie"}
 
 
for line in io . lines () do
    local letters = {}
    for ch in line : gsub ("%d", function (match) return words [match + 1] end)
                   : gmatch (".") do
        if letters [ch] == nil then letters [ch] = 0 end
        letters [ch] = letters [ch] + 1
    end
    local odds = 0
    for _, value in pairs (letters) do odds = odds + value % 2 end
    print (odds)
end
