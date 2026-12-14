#!/opt/homebrew/bin/tclsh

set i 0
set index [dict create]
foreach ch [split "qwertyuiopasdfghjklzxcvbnm" ""] {
    dict set index $ch $i
    incr i
}

while {[gets stdin line] >= 0} {
    set distance 0
    set pindex   0
    foreach ch [split $line ""] {
        set cindex [dict get $index $ch]
        incr distance [expr abs ([expr $pindex - $cindex])]
        set pindex $cindex
    }
    puts $distance
}
