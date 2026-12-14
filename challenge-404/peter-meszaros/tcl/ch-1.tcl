#!/usr/bin/env tclsh
#
# Task 1: Vowel Extractor
# 
# Submitted by: Mohammad Sajid Anwar
# 
# You are given a string of lowercase English letters.  Write a script to filter
# out every vowel (a, e, i, o, u) while preserving the relative order of all
# remaining characters and return the resulting string, or an empty string if no
# non-vowel characters remain.
# 
# Example 1
# 
#     Input: $str = "algorithm"
#     Output: "lgrthm"
# 
#     The vowels 'a' and 'o' are removed, leaving 'l', 'g', 'r', 't', 'h', 'm' in order.
# 
# Example 2
# 
#     Input: $str = "uoiea"
#     Output: ""
# 
#     Every character in the input is one of the five vowels, so all characters are dropped.
# 
# Example 3
# 
#     Input: $str = "rhythms"
#     Output: "rhythms"
# 
# Example 4
# 
#     Input: $str = "baaabaa"
#     Output: "bb"
# 
# Example 5
# 
#     Input: $str = "z"
#     Output: "z"
# 

package require Tcl 8.6
package require tcltest

set cases {
    {"algorithm"  "lgrthm" "Example 1"}
    {    "uoiea"        "" "Example 2"}
    {  "rhythms" "rhythms" "Example 3"}
    {  "baaabaa"      "bb" "Example 4"}
    {        "z"       "z" "Example 5"}
}

proc vowel_extractor {str} {
    regsub -all {[aeiou]} $str {} result
    return $result
}

tcltest::configure -verbose {pass}
foreach case $cases {
    tcltest::test [lindex $case 2] {} {
        vowel_extractor [lindex $case 0]
    } [lindex $case 1]
}

exit 0

