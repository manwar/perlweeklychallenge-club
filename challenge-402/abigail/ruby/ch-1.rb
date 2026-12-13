#!/opt/homebrew/opt/ruby/bin/ruby

ARGF . each_line {
    |line|
    puts (sprintf "%X", line . to_i) . gsub(/0/, "O")
                                     . gsub(/1/, "I")
                                     . gsub(/^.*[0-9].*$/, "") 
}
