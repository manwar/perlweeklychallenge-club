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

function map(seq, func)
   local out = {}
   for _, x in ipairs(seq) do
      table.insert(out, func(x))
   end
   return out
end

function sum(t)
   local ss = 0
   for i, k in ipairs(t) do
      ss = ss + k
   end
   return ss
end

function equalscore(a0)
   local achar = string.byte("a") - 1
   local a = map(split(a0), function(x) return string.byte(x) - achar end)
   local t = sum(a)
   if t % 2 ~= 0 then
      return false
   end
   local t2 = t // 2
   local ta = 0
   for _, c in ipairs(a) do
      ta = ta + c
      if ta == t2 then
         return true
      end
      if ta > t2 then
         break
      end
   end
   return false
end

if equalscore("aa") then
  io.write("Pass")
else
  io.write("FAIL")
end
io.write(" ")

if not equalscore("az") then
  io.write("Pass")
else
  io.write("FAIL")
end
io.write(" ")

if equalscore("fcba") then
  io.write("Pass")
else
  io.write("FAIL")
end
io.write(" ")

if equalscore("aaaa") then
  io.write("Pass")
else
  io.write("FAIL")
end
io.write(" ")

if not equalscore("abed") then
  io.write("Pass")
else
  io.write("FAIL")
end
print("")

