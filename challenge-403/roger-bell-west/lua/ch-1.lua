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

function oddletters(a0)
   local digits = {
      "zero",
      "one",
      "two",
      "three",
      "four",
      "five",
      "six",
      "seven",
      "eight",
      "nine"
   }
   local c = {}
   local a = a0
   while true do
      local d = a % 10
      for _, ch in ipairs(split(digits[d + 1])) do
         if c[ch] == nil then
            c[ch] = 1
         else
            c[ch] = c[ch] + 1
         end
      end
      a = a // 10
      if a == 0 then
         break
         end
   end
   local out = 0
   for _, i in pairs(c) do
      if i % 2 ~= 0 then
         out = out + 1
      end
   end
   return out
end

if oddletters(5) == 4 then
  io.write("Pass")
else
  io.write("FAIL")
end
io.write(" ")

if oddletters(33) == 0 then
  io.write("Pass")
else
  io.write("FAIL")
end
io.write(" ")

if oddletters(12) == 4 then
  io.write("Pass")
else
  io.write("FAIL")
end
io.write(" ")

if oddletters(204) == 7 then
  io.write("Pass")
else
  io.write("FAIL")
end
io.write(" ")

if oddletters(123) == 5 then
  io.write("Pass")
else
  io.write("FAIL")
end
print("")

