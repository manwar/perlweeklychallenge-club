#!/usr/bin/env tclsh
#
# Task 1: Odd Letters
# 
# Submitted by: Mohammad Sajid Anwar
# 
# You are given a positive integer. Write a script to convert each digit in the
# given integer into its equivalent lowercase English word ('zero' to 'nine') and
# return count of letters that appear odd number of times.
# 
# Example 1
# 
#     Input: $int = 5
#     Output: 4
# 
#     Word: "five"
#     Each letter (f,i,v,e) appears once, 4 odds.
# 
# Example 2
# 
#     Input: $int = 33
#     Output: 0
# 
#     Word: "threethree"
#     t,t,r: 2 times
#     e: 4 times
# 
#     None odd times.
# 
# Example 3
# 
#     Input: $int = 12
#     Output: 4
# 
#     Word: "onetwo"
#     o: 2 times
#     n,e,t,w: 1 time
# 
#     4 odds.
# 
# Example 4
# 
#     Input: $int = 204
#     Output: 7
# 
#     Word: "twozerofour"
# 
#     o: 3 times
#     r: 2 times
#     t,w,z,e,f,u: 1 time
# 
# Example 5
# 
#     Input: $int = 123
#     Output: 5
# 
#     Word: "onetwothree"
# 
#     o,t: 2 times
#     e: 3 times
#     n,w,h,r: 1 time
# 

package require Tcl 8.6
package require tcltest

set cases {
    {   5  4 "Example 1"}
    {  33  0 "Example 2"}
    {  12  4 "Example 3"}
    { 204  7 "Example 4"}
    { 123  5 "Example 5"}
}

proc odd_letters {int} {
    set words {
        zero one two three four five six seven eight nine
    }
    array set count {}
    foreach digit [split $int ""] {
        foreach letter [split [lindex $words $digit] ""] {
            if {[info exists count($letter)]} {
                incr count($letter)
            } else {
                set  count($letter) 1
            }
        }
    }
    set odd_count 0
    foreach {letter val} [array get count] {
        if {$val % 2 == 1} {
            incr odd_count
        }
    }
    return $odd_count
}

tcltest::configure -verbose {pass}
foreach case $cases {
    tcltest::test [lindex $case 2] {} {
        odd_letters [lindex $case 0]
    } [lindex $case 1]
}

exit 0

