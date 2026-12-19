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

function join(t)
   local out=""
   for i, v in ipairs(t) do
      out = out .. v
   end
   return out
end

function filter(seq, func)
   local out = {}
   for _, x in ipairs(seq) do
      if func(x) then
         table.insert(out, x)
      end
   end
   return out
end

function vowelextractor(a)
   return join(filter(split(a), function(c) return c ~= "a" and c ~= "e" and c ~= "i" and c ~= "o" and c ~= "u" end))
end

if vowelextractor("algorithm") == "lgrthm" then
  io.write("Pass")
else
  io.write("FAIL")
end
io.write(" ")

if vowelextractor("uoiea") == "" then
  io.write("Pass")
else
  io.write("FAIL")
end
io.write(" ")

if vowelextractor("rhythms") == "rhythms" then
  io.write("Pass")
else
  io.write("FAIL")
end
io.write(" ")

if vowelextractor("baaabaa") == "bb" then
  io.write("Pass")
else
  io.write("FAIL")
end
io.write(" ")

if vowelextractor("z") == "z" then
  io.write("Pass")
else
  io.write("FAIL")
end
print("")

