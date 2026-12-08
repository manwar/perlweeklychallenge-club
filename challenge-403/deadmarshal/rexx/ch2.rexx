#!/usr/local/env regina

say balanced_number('11')
say balanced_number('4202')
say balanced_number('25')
say balanced_number('937186')
say balanced_number('998877')

exit

balanced_number: procedure
  parse arg s
  t = 0
  do i = 1 to length(s)
    t = substr(s,i,1) - t
  end
  return t = 0
