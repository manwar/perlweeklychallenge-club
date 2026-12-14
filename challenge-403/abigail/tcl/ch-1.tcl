#!/opt/homebrew/bin/tclsh


proc to_word {ch} {
    set words "zero one two thr four five six svn eight ie"
    lindex $words $ch
}


while {[gets stdin line] >= 0} {
    set english [regsub -all -command {[0-9]} $line to_word]
    while {[regsub -all {(.)(.*)\1} $english {\2} english]} {}
    puts [string length $english]
}
