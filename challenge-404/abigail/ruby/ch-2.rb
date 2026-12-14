#!/opt/homebrew/opt/ruby/bin/ruby

i = 0
index = {}
"qwertyuiopasdfghjklzxcvbnm" . each_char {|ch| index [ch] = i; i += 1}

ARGF . each_line {
    |line|
    distance = 0
    pindex   = 0
    line . strip . each_char {
        |ch|
        distance += (index [ch] - pindex) . abs
        pindex    =  index [ch]
    }
    puts distance
}
