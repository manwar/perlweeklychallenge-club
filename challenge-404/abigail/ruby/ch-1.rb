#!/opt/homebrew/opt/ruby/bin/ruby

ARGF . each_line {
    |line|
    puts line . gsub(/[aeiou]/, "")
}
