#!/opt/homebrew/bin/tclsh

while {[gets stdin line] >= 0} {
    if {![regexp {^([^;]*);\1$}                    $line] &&
         [regexp {^([^;]*)[^;]?([^;]*);\1[^;]?\2$} $line]} {
        puts "true"
    } else {
        puts "false"
    }
}
