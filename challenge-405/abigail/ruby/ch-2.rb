#!/opt/homebrew/opt/ruby/bin/ruby

ARGF . each_line {
    |line|
    total = 0
    cur_l = 0
    prev  = " "
    line . strip . each_char {
        |ch|
        cur_l  = ch == prev ? cur_l + 1 : 1
        total += cur_l
        prev   = ch
    }
    puts total
}
