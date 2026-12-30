#! /usr/bin/lua

function abbreviationmagic(a)
   if #a <= 2 then
      return a
   else
      local b = string.sub(a, 1, 1)
      b = b .. (#a - 2)
      b = b .. string.sub(a, -1)
      return b
   end
end

if abbreviationmagic("dig") == "d1g" then
  io.write("Pass")
else
  io.write("FAIL")
end
io.write(" ")

if abbreviationmagic("internationalization") == "i18n" then
  io.write("Pass")
else
  io.write("FAIL")
end
io.write(" ")

if abbreviationmagic("weekly") == "w4y" then
  io.write("Pass")
else
  io.write("FAIL")
end
io.write(" ")

if abbreviationmagic("perl") == "p2l" then
  io.write("Pass")
else
  io.write("FAIL")
end
io.write(" ")

if abbreviationmagic("challenge") == "c7e" then
  io.write("Pass")
else
  io.write("FAIL")
end
print("")

