#!/usr/bin/env regina

say letters_only_hex('16')
say letters_only_hex('10')
say letters_only_hex('2748')
say letters_only_hex('4098')

exit

letters_only_hex: procedure
  parse arg n
  s = translate(d2x(n),'IO','10')
  if verify(s,'0123456789','M') > 0 then
    return ''
  return s
