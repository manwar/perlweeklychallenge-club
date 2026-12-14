#!/opt/homebrew/opt/ruby/bin/ruby

words = {
    "0" => "zero", "1" => "one", "2" => "two", "3" => "thr",   "4" => "four",
    "5" => "five", "6" => "six", "7" => "svn", "8" => "eight", "9" => "ie"
}

ARGF . each_line {
    |line|
    letters = {}
    line . strip . gsub(/[0-9]/, words)
         . each_char {|ch| letters [ch] ||= 0; letters [ch] += 1}
    odds = 0
    letters . each_value {|v| odds += v % 2}
    puts odds
}
