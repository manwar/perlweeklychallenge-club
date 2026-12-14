#!/usr/local/env regina

say vowel_extractor('algorithm')
say vowel_extractor('uoiea')
say vowel_extractor('rhythms')
say vowel_extractor('baaabaa')
say vowel_extractor('z')

exit

vowel_extractor: procedure
  parse arg s
  vowels = 'aeiouAEIOU'
  do i = 1 to length(s)
    s = changestr(substr(vowels,i,1),s,'')    
  end
  return s

