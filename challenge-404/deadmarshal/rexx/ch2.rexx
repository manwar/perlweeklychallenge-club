#!/usr/local/env regina

say total_distance('top')
say total_distance('reed')
say total_distance('zap')
say total_distance('qqq')
say total_distance('wer')

exit

total_distance: procedure
  parse arg s
  keyboard = 'qwertyuiopasdfghjklzxcvbnm'
  prev = 0
  sum = 0
  do i = 1 to length(s)
    idx = pos(substr(s,i,1),keyboard) - 1
    sum = sum + abs(prev - idx)
    prev = idx
  end
  return sum

