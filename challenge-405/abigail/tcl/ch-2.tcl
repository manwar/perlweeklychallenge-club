#!/opt/homebrew/bin/tclsh

while {[gets stdin line] >= 0} {
    set total  0
    set cur_l  0
    set prev  " "
    foreach ch [split $line {}] {
        if {$ch == $prev} {
            incr cur_l
        } else {
            set cur_l 1
        }
        incr total $cur_l
        set prev $ch
    }
    puts $total
}
