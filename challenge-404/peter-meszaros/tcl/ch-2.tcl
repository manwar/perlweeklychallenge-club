#!/usr/bin/env tclsh
#
# Task 2: Total Distance
# 
# Submitted by: Mohammad Sajid Anwar
# 
# You are given a string of lowercase English letters.  Write a script to compute
# the total distance a single pointer travels from index 0 to type each character
# sequentially. At each step, the move cost is the absolute difference between
# the current position and the next character's position, assuming the keyboard
# layout 'qwertyuiopasdfghjklzxcvbnm'.
# 
# Example 1
# 
#     Input: $str = "top"
#     Output: 9
# 
#     't' (index 4) = | 0 - 4 | = 4
#     'o' (index 8) = | 4 - 8 | = 4
#     'p' (index 9) = | 9 - 8 | = 1
#     Total distance = 4 + 5 + 1 = 9
# 
# Example 2
# 
#     Input: $str = "reed"
#     Output: 14
# 
#     'r' (index 3)  = | 0 - 3  | = 3
#     'e' (index 2)  = | 3 - 2  | = 1
#     'e' (index 2)  = | 2 - 2  | = 0
#     'd' (index 12) = | 2 - 12 | = 10
#     Total distance = 3 + 1 + 0 + 10 = 14
# 
# Example 3
# 
#     Input: $str = "zap"
#     Output: 29
# 
#     'z' (index 19) = | 0 - 19| = 19
#     'a' (index 10) = |19 - 10| = 9
#     'p' (index 9)  = |10 - 9 | = 1
#     Total distance = 19 + 9 + 1 = 29
# 
# Example 4
# 
#     Input: $str = "qqq"
#     Output: 0
# 
#     'q' (index 0). Each 'q' in "qqq" is already at index 0, giving costs |0 - 0| = 0 for each step.
#     Total distance = 0 + 0 + 0 = 0
# 
# Example 5
# 
#     Input: $str = "wer"
#     Output: 3
# 
#     'w' (index 1) = |0 - 1| = 1
#     'e' (index 2) = |1 - 2| = 1
#     'r' (index 3) = |2 - 3| = 1
#     Total distance = 1 + 1 + 1 = 3
# 

package require Tcl 8.6
package require tcltest

set cases {
    { "top"  9 "Example 1"}
    {"reed" 14 "Example 2"}
    { "zap" 29 "Example 3"}
    { "qqq"  0 "Example 4"}
    { "wer"  3 "Example 5"}
}

proc total_distance {str} {
    array set layout {
        q 0
        w 1
        e 2
        r 3
        t 4
        y 5
        u 6
        i 7
        o 8
        p 9
        a 10
        s 11
        d 12
        f 13
        g 14
        h 15
        j 16
        k 17
        l 18
        z 19
        x 20
        c 21
        v 22
        b 23
        n 24
        m 25
    }

    set pos 0
    set total 0

    foreach c [split $str ""] {
        set next $layout($c)
        set total [expr $total + abs($pos - $next)]
        set pos $next
    }
    return $total
}

tcltest::configure -verbose {pass}
foreach case $cases {
    tcltest::test [lindex $case 2] {} {
       total_distance [lindex $case 0]
    } [lindex $case 1]
}

exit 0

