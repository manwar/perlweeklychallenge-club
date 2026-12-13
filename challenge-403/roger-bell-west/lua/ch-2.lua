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

function balancednumber(a)
   local tot = 0
   for _, d in ipairs(split(a)) do
      tot = -tot + d
   end
   return tot == 0
end

if balancednumber("11") then
  io.write("Pass")
else
  io.write("FAIL")
end
io.write(" ")

if balancednumber("4202") then
  io.write("Pass")
else
  io.write("FAIL")
end
io.write(" ")

if not balancednumber("25") then
  io.write("Pass")
else
  io.write("FAIL")
end
io.write(" ")

if not balancednumber("937186") then
  io.write("Pass")
else
  io.write("FAIL")
end
io.write(" ")

if balancednumber("998877") then
  io.write("Pass")
else
  io.write("FAIL")
end
print("")

