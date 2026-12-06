#! /usr/bin/lua

function circularstringrotations(st, dir)
   local roll = 0
   for _, v in ipairs(dir) do
      if v[1] == 0 then
         roll = roll + v[2]
      else
         roll = roll - v[2]
      end
   end
   roll = roll % #st
   while roll < 0 do
      roll = roll + #st
   end
   return string.sub(st .. st, roll + 1, roll + #st)
end

if circularstringrotations("hello", {{1, 3}, {0, 3}}) == "hello" then
  io.write("Pass")
else
  io.write("FAIL")
end
io.write(" ")

if circularstringrotations("abcd", {{1, 6}}) == "cdab" then
  io.write("Pass")
else
  io.write("FAIL")
end
io.write(" ")

if circularstringrotations("coding", {{0, 4}, {1, 2}}) == "dingco" then
  io.write("Pass")
else
  io.write("FAIL")
end
io.write(" ")

if circularstringrotations("planet", {{0, 11}, {1, 4}, {0, 2}}) == "netpla" then
  io.write("Pass")
else
  io.write("FAIL")
end
io.write(" ")

if circularstringrotations("z", {{0, 5}, {1, 9}}) == "z" then
  io.write("Pass")
else
  io.write("FAIL")
end
io.write(" ")

if circularstringrotations("jubilee", {{0, 12}, {1, 3}, {0, 9}}) == "leejubi" then
  io.write("Pass")
else
  io.write("FAIL")
end
print("")

