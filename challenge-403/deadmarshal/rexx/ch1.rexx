#!/usr/local/env regina

say odd_letters(5)
say odd_letters(33)
say odd_letters(12)
say odd_letters(204)
say odd_letters(123)

exit

count_letters: procedure
  parse arg s
  h. = 0
  do i = 1 to length(s)
    c = substr(s,i,1)
    h.c = h.c + 1
  end
  n = 0
  do i = 1 to length(s)
    c = substr(s,i,1)
    if h.c // 2 = 1 then n = n + 1
    h.c = -1
  end
  return n

odd_letters: procedure
  parse arg s
  words.0 = 'zero';  words.1 = 'one'
  words.2 = 'two';   words.3 = 'three'
  words.4 = 'four';  words.5 = 'five'
  words.6 = 'six';   words.7 = 'seven'
  words.8 = 'eight'; words.9 = 'nine'

  str = ''
  do i = 1 to length(s)
    d = substr(s,i,1)
    str = str || words.d
  end
  return count_letters(str)
