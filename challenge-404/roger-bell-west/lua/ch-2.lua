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

function windows(a, size, offset)
   local out = {}
   for i = 1, #a - size + 1, offset do
      local w = {}
      for j = 0, size - 1 do
         if i + j <= #a then
            table.insert(w, a[i + j])
         end
      end
      table.insert(out, w)
   end
   return out
end

function totaldistance(a)
   local kbd = {}
   for i, c in ipairs({
         'q', 'w', 'e', 'r', 't', 'y', 'u', 'i', 'o', 'p',
         'a', 's', 'd', 'f', 'g', 'h', 'j', 'k', 'l',
         'z', 'x', 'c', 'v', 'b', 'n', 'm'
   }) do
      kbd[c] = i
   end
   local tot = 0
   local cl = split(a)
   table.insert(cl, 1, 'q')
   for _i, c in ipairs(windows(cl, 2, 1)) do
      tot = tot + math.abs(kbd[c[1]] - kbd[c[2]])
   end
   return tot
end

if totaldistance("top") == 9 then
  io.write("Pass")
else
  io.write("FAIL")
end
io.write(" ")

if totaldistance("reed") == 14 then
  io.write("Pass")
else
  io.write("FAIL")
end
io.write(" ")

if totaldistance("zap") == 29 then
  io.write("Pass")
else
  io.write("FAIL")
end
io.write(" ")

if totaldistance("qqq") == 0 then
  io.write("Pass")
else
  io.write("FAIL")
end
io.write(" ")

if totaldistance("wer") == 3 then
  io.write("Pass")
else
  io.write("FAIL")
end
print("")

