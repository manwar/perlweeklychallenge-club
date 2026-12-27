#!/opt/homebrew/opt/ruby/bin/ruby

ARGF . each_line {
    |line|
    puts (!(line =~ /^([^;]*);\1$/) and
            line =~ /^([^;]*)[^;]?([^;]*);\1[^;]?\2$/) ? "true" : "false"
}
