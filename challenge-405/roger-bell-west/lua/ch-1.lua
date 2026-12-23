#! /usr/bin/lua

function levenshtein_distance(s,t)
    if s == '' then return t:len() end
    if t == '' then return s:len() end

    local s1 = s:sub(2, -1)
    local t1 = t:sub(2, -1)

    if s:sub(0, 1) == t:sub(0, 1) then
        return levenshtein_distance(s1, t1)
    end

    return 1 + math.min(
        levenshtein_distance(s1, t1),
        levenshtein_distance(s,  t1),
        levenshtein_distance(s1, t )
      )
end

function singlecharacterdelta(a, b)
   return levenshtein_distance(a, b) == 1
end

if singlecharacterdelta("ab", "acb") then
  io.write("Pass")
else
  io.write("FAIL")
end
io.write(" ")

if singlecharacterdelta("1203", "1213") then
  io.write("Pass")
else
  io.write("FAIL")
end
io.write(" ")

if singlecharacterdelta("a", "") then
  io.write("Pass")
else
  io.write("FAIL")
end
io.write(" ")

if not singlecharacterdelta("cab", "ad") then
  io.write("Pass")
else
  io.write("FAIL")
end
io.write(" ")

if not singlecharacterdelta("abc", "abc") then
  io.write("Pass")
else
  io.write("FAIL")
end
print("")

