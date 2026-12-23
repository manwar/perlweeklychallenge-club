#! /usr/bin/lua

function split(t)
   local cl = {}
   string.gsub(t,
               "(.)",
               function(c)
                  table.insert(cl, c)
               end
   )
   return cl
end

function all(tab, func)
   for _, v in ipairs(tab) do
      if not func(v) then
         return false
      end
   end
   return true
end

function substringcounter(a0)
   local t = 0
   local a = split(a0)
   local i = 1
   while true do
      if i > #a then
         break
      end
      for j = #a0, i, -1 do
         if all(split(string.sub(a0, i, j)),
                function(x)
                   return x == a[i]
                end
         ) then
            tx = j - i + 1
            t = t + tx * (tx + 1) / 2
            i = j + 1
            break
         end
      end
   end
   return t
end

if substringcounter("zzzz") == 10 then
  io.write("Pass")
else
  io.write("FAIL")
end
io.write(" ")

if substringcounter("abcd") == 4 then
  io.write("Pass")
else
  io.write("FAIL")
end
io.write(" ")

if substringcounter("xxyyxx") == 9 then
  io.write("Pass")
else
  io.write("FAIL")
end
io.write(" ")

if substringcounter("bbbabbb") == 13 then
  io.write("Pass")
else
  io.write("FAIL")
end
io.write(" ")

if substringcounter("m") == 1 then
  io.write("Pass")
else
  io.write("FAIL")
end
print("")

