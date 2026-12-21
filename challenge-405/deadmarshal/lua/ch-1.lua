#!/usr/bin/env lua

local function single_character_delta(s,t)
  assert(type(s) == 'string' and type(t) == 'string',
	 's and t must both be strings!')
  local m,n = #s,#t
  if #s < #t then return single_character_delta(t,s) end
  if m - n > 1 then return false end
  for i=1,n do
    if s:byte(i) ~= t:byte(i) then
      if #s == #t then return s:sub(i+1) == t:sub(i+1) end
      return s:sub(i+1) == t:sub(i)
    end
  end
  return m == n+1
end

local tests = {
  {"ab","acb",true},
  {"1203","1213",true},
  {"a","",true},
  {"cab","ad",false},
  {"abc","abc",false},
}

for _, case in ipairs(tests) do
  local s,t,expected = case[1],case[2],case[3]
  assert(single_character_delta(s,t) == expected,
         string.format("failed for %q and %q",s,t))
end

print("all tests passed")

