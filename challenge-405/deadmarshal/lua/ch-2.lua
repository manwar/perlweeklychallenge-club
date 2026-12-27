#!/usr/bin/env lua

local function substring_counter(s)
  assert(type(s) == 'string','s must be a string!')
  local sum,run = 0,0
  for i=1,#s do
    if i > 1 and s:sub(i,i) == s:sub(i-1,i-1) then
      run = run + 1
    else
      run = 1
    end
    sum = sum + run
  end
  return sum
end

local tests = {
  {"zzzz",10},
  {"abcd",4},
  {"xxyyxx",9},
  {"bbbabbb",13},
  {"m",1},
}

for i, case in ipairs(tests) do
  local input, expected = case[1], case[2]
  local got = substring_counter(input)
  assert(got == expected,
         string.format("Example %d: substring_counter(%q) = "
		       .. "%d, want %d",
		       i,input,got,expected))
end

print("all tests passed")

