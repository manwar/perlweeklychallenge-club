#!/opt/homebrew/bin/lua
 
 
for line in io . lines () do
    local total = 0
    local cur_l = 0
    local prev  = " "
    for ch in line : gmatch (".") do
        if   ch == prev
        then cur_l = cur_l + 1
        else cur_l = 1
        end
        total = total + cur_l
        prev  = ch
    end
    print (total)
end
