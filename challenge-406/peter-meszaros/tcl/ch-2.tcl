#!/usr/bin/env tclsh
#
# Task 2: Equal Score
# 
# Submitted by: Mohammad Sajid Anwar
# 
# You are given a string of lowercase English letters.  The score of a string is
# the sum of the positions of its characters in the alphabet, where 'a' = 1, 'b'
# = 2, ..., 'z' = 26.  Write a script to find out if there exists an index i such
# that the given string can be split into two non-empty substrings str[0..i] and
# str[(i + 1)..(n - 1)] that have equal scores. The score of a string is the sum
# of the positions of its characters in the alphabets: a=1, b=2 etc.
# 
# Example 1
# 
#     Input: $str = "aa"
#     Output: true
# 
#     Split at i = 0: Left "b" = 2, Right "b" = 2
# 
# Example 2
# 
#     Input: $str = "az"
#     Output: false
# 
#     Split at i = 0: Left "a" = 1, Right "z" = 26
# 
# Example 3
# 
#     Input: $str = "fcba"
#     Output: true
# 
#     Split at i = 0: Left "f" = 6 (length 1), Right "cba" = 3 + 2 + 1 = 6 (length 3)
# 
# Example 4
# 
#     Input: $str = "aaaa"
#     Output: true
# 
#     Split at i = 1: Left "aa" = 1 + 1 = 2, Right "aa" = 1 + 1 = 2
# 
# Example 5
# 
#     Input: $str = "abed"
#     Output: false
# 
#     i = 0: Left "a" = 1, Right "bed" = 11
#     i = 1: Left "ab" = 3, Right "ed" = 9
#     i = 2: Left "abe" = 8, Right "d" = 4
# 

package require Tcl 8.6
package require tcltest

set cases {
    {"aa"    true "Example 1"}
    {"az"   false "Example 2"}
    {"fcba"  true "Example 3"}
    {"aaaa"  true "Example 4"}
    {"abed" false "Example 5"}
}

proc equal_score {str} {
    proc ladd l {
        return [expr [join $l +]+0]
    }

    set len [string length $str]
    foreach char [split $str ""] {
        lappend scores [expr [scan $char %c] - [scan "a" %c] + 1]
    }

    for {set i 1} {$i < $len} {incr i} {
        set left  [lrange $scores 0 [expr $i - 1]]
        set right [lrange $scores $i end]
        if {[ladd $left] == [ladd $right]} {
            return true
        }
    }

    return false
}

tcltest::configure -verbose {pass}
foreach case $cases {
    tcltest::test [lindex $case 2] {} {
        equal_score [lindex $case 0]
    } [lindex $case 1]
}

exit 0


