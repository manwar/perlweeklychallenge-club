#!/usr/bin/env regina

say circular_string_rotations('hello','1 3 0 3')
say circular_string_rotations('abcd','1 6')
say circular_string_rotations('coding','0 4 1 2')
say circular_string_rotations('planet','0 11 1 4 0 2')
say circular_string_rotations('z','0 5 1 9')
say circular_string_rotations('jubilee','0 12 1 3 0 9')

exit

circular_string_rotations: procedure
  parse arg str,dirs
  n = length(str)
  shift = 0
  do i = 1 to words(dirs) by 2
    flag = word(dirs,i)
    amt = word(dirs,i+1)
    if flag \= 0 then shift = shift - amt
    else shift = shift + amt
  end
  shift = ((shift // n) + n) // n
  return substr(str,shift+1) || substr(str,1,shift)

