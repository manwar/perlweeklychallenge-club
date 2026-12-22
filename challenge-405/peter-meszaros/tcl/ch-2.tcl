#!/usr/bin/env tclsh
#
# Task 2: Substring Counter
# 
# Submitted by: Mohammad Sajid Anwar
# 
# You are given a string of lowercase English letters. Write a script to find
# the total count of contiguous non-empty substrings whose characters are all
# identical. Each positional occurrence of a uniform substring is counted
# separately by summing over every consecutive run of matching characters.
# 
# Example 1
# 
#     Input: $str = "zzzz"
#     Output: 10
# 
#     Substrings ("z" x 4, "zz" x 3, "zzz" x 2, "zzzz" x 1) => 10.
# 
# Example 2
# 
#     Input: $str = "abcd"
#     Output: 4
# 
#     Substrings ("a", "b", "c", "d") have one distinct letter => 4.
# 
# Example 3
# 
#     Input: $str = "xxyyxx"
#     Output: 9
# 
#     Substrings ("xx", "yy", "xx") have lengths 2, 2, and 2.
#     Each contributes (2 x 3)/2 = 3 substrings => 3 + 3 + 3 = 9.
# 
# Example 4
# 
#     Input: $str = "bbbabbb"
#     Output: 13
# 
#     "bbb" (3 -> 6 substrings)
#     "a" (1 -> 1 substring)
#     "bbb" (3 -> 6 substrings)
#     6 + 1 + 6 = 13
# 
# Example 5
# 
#     Input: $str = "m"
#     Output: 1
# 


package require Tcl 8.6
package require tcltest

set cases {
    {   "zzzz" 10 "Example 1"}
    {   "abcd"  4 "Example 2"}
    { "xxyyxx"  9 "Example 3"}
    {"bbbabbb" 13 "Example 4"}
    {      "m"  1 "Example 5"}
    {      ""   0 "Example 6"}
}

proc substring_counter {str} {
   set total 0
    foreach {match _} [regexp -all -inline {(.)\1*} $str] {
        set k [string length $match]
        incr total [expr $k * ($k + 1) / 2]
    }
    return $total
}

tcltest::configure -verbose {pass}
foreach case $cases {
    tcltest::test [lindex $case 2] {} {
        substring_counter [lindex $case 0]
    } [lindex $case 1]
}

exit 0

