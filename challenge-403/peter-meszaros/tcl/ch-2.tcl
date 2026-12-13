#!/usr/bin/env tclsh
#
# Task 2: Balanced Number
# 
# Submitted by: Mohammad Sajid Anwar
# 
# You are given a string containing only digits.  Write a script to find out if
# the given number is balanced. A string of digits is balanced if the sum of the
# digits at even indices is equal to the sum of digits at odd indices.
# 
# Example 1
# 
#     Input: $num = "11"
#     Output: true
# 
#     Odd: 1
#     Even: 1
# 
# Example 2
# 
#     Input: $num = "4202"
#     Output: true
# 
#     Odd:  4,0 => 4 + 0 => 4
#     Even: 2,2 => 2 + 2 => 4
# 
# Example 3
# 
#     Input: $num = "25"
#     Output: false
# 
# Example 4
# 
#     Input: $num = "937186"
#     Output: false
# 
#     Odd: 9,7,8 => 9 + 7 + 8 => 24
#     Even: 3,1,6 => 3 + 1 + 6 => 10
# 
# Example 5
# 
#     Input: $num = "998877"
#     Output: true
# 

package require Tcl 8.6
package require tcltest

set cases {
    {    "11"  true "Example 1"}
    {  "4202"  true "Example 2"}
    {    "25" false "Example 3"}
    {"937186" false "Example 4"}
    {"998877"  true "Example 5"}
}

proc balanced_number {num} {
    set odd_sum 0
    set even_sum 0

    for {set i 0} {$i < [string length $num]} {incr i} {
        set digit [string index $num $i]
        if {$i % 2 == 0} {
            incr even_sum $digit
        } else {
            incr odd_sum $digit
        }
    }

    return [expr $odd_sum == $even_sum ? true : false]
}

tcltest::configure -verbose {pass}
foreach case $cases {
    tcltest::test [lindex $case 2] {} {
        balanced_number [lindex $case 0]
    } [lindex $case 1]
}

exit 0

