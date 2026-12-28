require "levenshtein"

def single_char_delta(source : String, target : String)
  Levenshtein.distance(source, target) == 1
end

puts single_char_delta("ab", "acb") == true
puts single_char_delta("1203", "1213") == true
puts single_char_delta("a", "") == true
puts single_char_delta("cab", "ad") == false
puts single_char_delta("abc", "abc") == false

