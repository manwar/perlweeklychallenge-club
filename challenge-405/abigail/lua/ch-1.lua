#!/opt/homebrew/bin/lua
 
 
for line in io . lines () do
    if not line : find ("^([^;]*);%1$") and
           line : find ("^([^;]*)[^;]?([^;]*);%1[^;]?%2$") then
        print ("true")
    else
        print ("false")
    end
end
