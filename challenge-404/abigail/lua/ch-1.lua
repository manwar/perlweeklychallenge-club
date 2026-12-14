#!/opt/homebrew/bin/lua
 
 
for line in io . lines () do
    output = line : gsub ("[aeiou]", "")
    print (output)
end
