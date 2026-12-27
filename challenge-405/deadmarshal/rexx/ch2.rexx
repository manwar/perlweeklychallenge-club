#!/usr/local/env regina

tests.0 = 5
tests.1 = 'zzzz';    results.1 = 10
tests.2 = 'abcd';    results.2 = 4
tests.3 = 'xxyyxx';  results.3 = 9
tests.4 = 'bbbabbb'; results.4 = 13
tests.5 = 'm';       results.5 = 1

failed = 0
do i = 1 to tests.0
  got = substring_counter(tests.i)
  if got \== results.i then do
    say '"'tests.i'": expected' results.i', got' got
    failed = failed + 1
  end
end

say tests.0 - failed 'passed,' failed 'failed'

exit (failed > 0)

substring_counter: procedure
  parse arg s
  sum = 0
  run = 0
  prev = ''
  do i = 1 to length(s)
    c = substr(s,i,1)
    if c == prev then run = run + 1
    else run = 1
    sum = sum + run
    prev = c
  end
  return sum

