#!/opt/homebrew/bin/lua


local order = "qwertyuiopasdfghjklzxcvbnm"
local i     = 0
local index = {}
for ch in order : gmatch ("[a-z]") do
    index [ch] = i
    i = i + 1
end
 
 
for line in io . lines () do
    local distance = 0
    local pindex   = 0
    for ch in line : gmatch ("[a-z]") do
        distance = distance + math . abs (pindex - index [ch])
        pindex   = index [ch]
    end
    print (distance)
end
