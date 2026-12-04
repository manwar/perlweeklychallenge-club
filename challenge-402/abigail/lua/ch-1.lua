#!/opt/homebrew/bin/lua
 
 
for line in io . lines () do
    local output = string . format ("%X", line) : gsub ("0", "O")
                                                : gsub ("1", "I")
                                                : gsub ("^.*[0-9].*$", "")
    print (output)
end
