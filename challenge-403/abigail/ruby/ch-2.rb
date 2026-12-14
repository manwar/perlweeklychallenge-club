#!/opt/homebrew/opt/ruby/bin/ruby

ARGF . each_line {
    |line|
    total = 0
    dir   = 1
    line . strip . each_char {|ch| total += ch . to_i * (dir *= -1)}
    puts total == 0 ? "true" : "false"
}
