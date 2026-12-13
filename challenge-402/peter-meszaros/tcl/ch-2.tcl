#!/usr/bin/env tclsh
#
# Task 2: Circular String Rotations
# 
# Submitted by: Mohammad Sajid Anwar
# 
# You are given a string containing lowercase English letters and directions
# array in the form [direction, amount]. The direction 0 is left shift and
# direction 1 is right shift.  Write a script to apply the sequence of left and
# right rotations to the given string and return the final string.
# 
# Example 1
# 
#     Input: $str = "hello"
#            @directions = ([1, 3], [0, 3])
#     Output: "hello"
# 
#     Operation 1: [1,3]
#     Right 1: "ohell"
#     Right 2: "lohel"
#     Right 3: "llohe"
# 
#     Operation 2: [0, 3]
#     Left 1: "lohel"
#     Left 2: "ohell"
#     Left 3: "hello"
# 
# Example 2
# 
#     Input: $str = "abcd"
#            @directions = ([1, 6])
#     Output: "cdab"
# 
# Example 3
# 
#     Input: $str = "coding"
#            @directions = ([0, 4], [1, 2])
#     Output: "dingco"
# 
# Example 4
# 
#     Input: $str = "planet"
#            @directions = ([0, 11], [1, 4], [0, 2])
#     Output: "netpla"
# 
# Example 5
# 
#     Input: $str = "z"
#            @directions = ([0, 5], [1, 9])
#     Output: "z"
# 
# Example 6
# 
#     Input: $str = "jubilee"
#            @directions = ([0, 12], [1, 3], [0, 9])
#     Output: "leejubi"
# 

package require Tcl 8.6
package require tcltest

set cases {
    {{"hello"   {{1 3} {0 3}}}        "hello"   "Example 1"}
    {{"abcd"    {{1 6}}}              "cdab"    "Example 2"}
    {{"coding"  {{0 4} {1 2}}}        "dingco"  "Example 3"}
    {{"planet"  {{0 11} {1 4} {0 2}}} "netpla"  "Example 4"}
    {{"z"       {{0 5} {1 9}}}        "z"       "Example 5"}
    {{"jubilee" {{0 12} {1 3} {0 9}}} "leejubi" "Example 6"}
}

proc circular_string_rotations {p} {
    set str  [lindex $p 0]
    set dirs [lindex $p 1]

    set len [string length $str]
    if {$len <= 1} {
        return $str
    }

    foreach d $dirs {
        set dir [lindex $d 0]
        set amount [lindex $d 1]
        set amount [expr $amount % $len]

        if {$dir == 0} {
            set str [string range $str $amount end][string range $str 0 [expr $amount - 1]]
        } elseif {$dir == 1} {
            set str [string range $str [expr $len - $amount] end][string range $str 0 [expr $len - $amount - 1]]
        }
    }
    return $str
}

tcltest::configure -verbose {pass}
foreach case $cases {
    tcltest::test [lindex $case 2] {} {
        circular_string_rotations [lindex $case 0]
    } [lindex $case 1]
}

exit 0

