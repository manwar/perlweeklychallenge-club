#!/usr/bin/env tclsh
#
# Task 1: Letters Only Hex
# 
# Submitted by: Mohammad Sajid Anwar
# 
# You are given a string representing a decimal integer >= 1 without leading
# zeros.  Write a script that to convert the given string into its uppercase
# hexadecimal representation. Replace every digit '0' with the letter 'O', also
# replace every digit '1' with the letter 'I'. The resulting string should only
# contain characters: 'A', 'B', 'C', 'D', 'E', 'F', 'I', and 'O'.
# 
# Example 1
# 
#     Input: $expr = "16"
#     Output: "IO"
# 
# Example 2
# 
#     Input: $expr = "10"
#     Output: "A"
# 
# Example 3
# 
#     Input: $expr = "2748"
#     Output: "ABC"
# 
# Example 4
# 
#     Input: $expr = "4098"
#     Output: ""
# 
#     Hex equivalent: 1002 => IOO2
#     Mostly valid characters (1, 0, 0), but fails because of a single '2'.
# 

package require Tcl 8.6
package require tcltest

set cases {
    {  16  "IO"  "Example 1"}
    {  10   "A"  "Example 2"}
    {2748 "ABC"  "Example 3"}
    {4098    ""  "Example 4"}
}

proc letters_only_hex {expr} {
    set hex [string toupper [format %X $expr]]
    if {[regexp {[^A-F10]} $hex]} {
        return ""
    }
    set hex [string map {0 O 1 I} $hex]
    return $hex
}

tcltest::configure -verbose {pass}
foreach case $cases {
    tcltest::test [lindex $case 2] {} {
        letters_only_hex [lindex $case 0]
    } [lindex $case 1]
}

exit 0

