#!/usr/bin/env tclsh
#
# Task 2: Reconstruct Digits
# 
# Submitted by: Mohammad Sajid Anwar
# 
# You are given a string containing an out-of-order English representation of
# digits 0-9.  Write a script to return the digits in ascending order.
# 
# Example 1
# 
#     Input: $str = "zroezerotwotwotwo"
#     Output: "00222"
# 
#     'z' appears two times => two "zero"
#     'w' appears three times => three "two"
# 
# Example 2
# 
#     Input: $str = "sveeeinght"
#     Output: "78"
# 
#     'g' appears one time => one "eight"
#     Removing the letters of "eight" leaves "sveen".
#     Now 'v' appears one time => one "seven"
# 
# Example 3
# 
#     Input: $str = "onenineninefive"
#     Output: "1599"
# 
#     'f' appears one time => one "five"
#     After removing "five", 'o' appears one time => one "one".
#     The remaining letters are "ninenine", where 'i' appears two times => two "nine".
# 
# Example 4
# 
#     Input: $str = "zeroonetwothreeeightfivesixsevenninefour"
#     Output: "0123456789"
# 
#     The input contains the scrambled letters of every single digit from 0 through 9 exactly once:
#     "zero", "one", "two", "three", "four", "five", "six", "seven", "eight", "nine".
# 
# Example 5
# 
#     Input: $str = "ninenineninenine"
#     Output: "9999"
# 
#     Character counts: 'n' = 8, 'i' = 4, 'e' = 4.
#     Every set of letters matches "nine", giving four 9s.
# 

package require Tcl 8.6
package require tcltest

set cases {
    {"zroezerotwotwotwo"                        "00222"      "Example 1"}
    {"sveeeinght"                               "78"         "Example 2"}
    {"onenineninefive"                          "1599"       "Example 3"}
    {"zeroonetwothreeeightfivesixsevenninefour" "0123456789" "Example 4"}
    {"ninenineninenine"                         "9999"       "Example 5"}
}

proc reconstruct_digits {str} {
    set digits {
        {0 z}
        {2 w}
        {4 u}
        {6 x}
        {8 g}
        {3 h}
        {5 f}
        {7 s}
        {9 i}
        {1 o}
    }

    set words {
        zero one two three four five six seven eight nine
    }

    array set count {}
    foreach c [split $str ""] {
        incr count($c)
    }

    array set result {}
    foreach pair $digits {
        lassign $pair digit key
        set n [expr {[info exists count($key)] ? $count($key) : 0}]
        set result($digit) $n
        foreach c [split [lindex $words $digit] ""] {
            if {[info exists count($c)]} {
                set count($c) [expr $count($c) - $n]
            }
        }
    }

    set output ""
    for {set i 0} {$i <= 9} {incr i} {
        append output [string repeat $i $result($i)]
    }
    return $output
}

tcltest::configure -verbose {pass}
foreach case $cases {
    tcltest::test [lindex $case 2] {} {
        reconstruct_digits [lindex $case 0]
    } [lindex $case 1]
}

exit 0

