#!/usr/bin/env tclsh
#
# Task 1: Abbreviation Magic
# 
# Submitted by: Mohammad Sajid Anwar
# 
# You are given a string of lowercase English letters.  Write a script to create
# abbreviation of the given string using the expression: first_char + str(length
# - 2) + last_char when the string size is > 2 otherwise keep it as is.
# 
# Example 1
# 
#     Input: $str = "dig"
#     Output: "d1g"
# 
# Example 2
# 
#     Input: $str = "internationalization"
#     Output: "i18n"
# 
# Example 3
# 
#     Input: $str = "weekly"
#     Output: "w4y"
# 
# Example 4
# 
#     Input: $str = "perl"
#     Output: "p2l"
# 
# Example 5
# 
#     Input: $str = "challenge"
#     Output: "c7e"
# 

package require Tcl 8.6
package require tcltest

set cases {
    {"dig"                  "d1g"  "Example 1"}
    {"internationalization" "i18n" "Example 2"}
    {"weekly"               "w4y"  "Example 3"}
    {"perl"                 "p2l"  "Example 4"}
    {"challenge"            "c7e"  "Example 5"}
}

proc abbreviation_magic {str} {
    set len [string length $str]
    if {$len <= 2} {
        return $str
    } else {
        return "[string index $str 0][expr $len - 2][string index $str end]"
    }
}

tcltest::configure -verbose {pass}
foreach case $cases {
    tcltest::test [lindex $case 2] {} {
        abbreviation_magic [lindex $case 0]
    } [lindex $case 1]
}

exit 0


