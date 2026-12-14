#!/opt/homebrew/bin/lua
 
 
for line in io . lines () do
    local total = 0
    local dir   = 1
    for ch in line : gmatch ("[0-9]") do
        total = total + ch * dir
        dir   = dir * -1
    end
    if total == 0
    then print ("true")
    else print ("false")
    end
end
