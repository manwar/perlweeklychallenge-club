#! /usr/bin/lua

function join(t)
   local out=""
   for i, v in ipairs(t) do
      out = out .. v
   end
   return out
end

function lettersonlyhex(a0)
   local a = 0 + a0
   local v = {}
   while true do
      local d = a % 16
      if d > 9 then
         table.insert(v, 1, string.char(55 + d))
      elseif d == 0 then
         table.insert(v, 1, "O")
      elseif d == 1 then
         table.insert(v, 1, "I")
      else
         return ""
      end
      a = a // 16
      if a == 0 then
         break
      end
   end
   return join(v)
end

if lettersonlyhex("16") == "IO" then
  io.write("Pass")
else
  io.write("FAIL")
end
io.write(" ")

if lettersonlyhex("10") == "A" then
  io.write("Pass")
else
  io.write("FAIL")
end
io.write(" ")

if lettersonlyhex("2748") == "ABC" then
  io.write("Pass")
else
  io.write("FAIL")
end
io.write(" ")

if lettersonlyhex("4098") == "" then
  io.write("Pass")
else
  io.write("FAIL")
end
io.write(" ")

if lettersonlyhex("68719476735") == "FFFFFFFFF" then
  io.write("Pass")
else
  io.write("FAIL")
end
print("")

