#!/usr/local/env regina

passed = 0
failed = 0

call check 'ab','acb',1
call check '1203','1213',1
call check 'a','',1
call check 'cab','ad',0
call check 'abc','abc',0

say passed 'passed,' failed 'failed'

exit (failed > 0)

check: procedure expose passed failed
  parse arg s,t,expected
  got = single_character_delta(s,t)
  if got == expected then passed = passed + 1
  else do
    failed = failed + 1
    say 'FAIL line' sigl': ("'s'", "'t'") expected' expected', got' got
  end
  return

single_character_delta: procedure
  parse arg s,t
  m = length(s)
  n = length(t)
  if m < n then return single_character_delta(t,s)
  if m - n > 1 then return 0

  do i = 1 to n
    if substr(s,i,1) \== substr(t,i,1) then do
      if m = n then return substr(s,i+1) == substr(t,i+1)
      return substr(s,i+1) == substr(t,i)
      end
  end
  return m = n + 1

