#!/opt/homebrew/bin/tclsh

while {[gets stdin line] >= 0} {
    set output [format %X $line]
    regsub -all {0}           $output O  output
    regsub -all {1}           $output I  output
    regsub      {^.*[0-9].*$} $output {} output
    puts $output
}
