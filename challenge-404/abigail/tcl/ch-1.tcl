#!/opt/homebrew/bin/tclsh

while {[gets stdin line] >= 0} {
    puts [regsub -all {[aeiou]} $line {}]
}
