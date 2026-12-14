#!/opt/homebrew/bin/tclsh

while {[gets stdin line] >= 0} {
    set total 0
    set dir   1
    foreach ch [split $line ""] {
        set total [expr $total + $dir * $ch]
        set dir   [expr $dir * -1]
    }
    puts [expr $total == 0 ? "true" : "false"]
}
