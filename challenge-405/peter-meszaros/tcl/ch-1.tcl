#!/usr/bin/env tclsh
#
# Task 1: Single Character Delta
# 
# Submitted by: Mohammad Sajid Anwar
# 
# You are given two strings, $source and $target. Write a script if you can
# transform $source into $target using exactly one of the following operations.
# 
#     Insert: add one character into $source to form $target
#     Delete: Remove one character from $source to form $target
#     Replace: Change one character in $source to a different character to form $target
# 
# Example 1
# 
#     Input: $source = "ab"
#            $target = "acb"
#     Output: true
# 
#     Insert 'c' in 'ab'.
# 
# Example 2
# 
#     Input: $source = "1203"
#            $target = "1213"
#     Output: true
# 
#     Replace '0' with '1' in '1203'.
# 
# Example 3
# 
#     Input: $source = "a"
#            $target = ""
#     Output: true
# 
#     Delete 'a' from 'a'.
# 
# Example 4
# 
#     Input: $source = "cab"
#            $target = "ad"
#     Output: false
# 
#     Requires more than one edit.
# 
# Example 5
# 
#     Input: $source = "abc"
#            $target = "abc"
#     Output: false
# 
#     Zero edits needed.
# 

package require Tcl 8.6
package require tcltest

set cases {
    {{  "ab"  "acb"}  true "Example 1"}
    {{"1203" "1213"}  true "Example 2"}
    {{   "a"     ""}  true "Example 3"}
    {{ "cab"   "ad"} false "Example 4"}
    {{ "abc"  "abc"} false "Example 5"}
}

proc single_character_delta {p} {
    set source [lindex $p 0]
    set target [lindex $p 1]

    set lensrc [string length $source]
    set lentgt [string length $target]

    if {$source eq $target || abs($lensrc - $lentgt) > 1} {
        return false
    }

    if {$lensrc == $lentgt} {
        set diff 0
        for {set i 0} {$i < $lensrc} {incr i} {
            if {[string index $source $i] ne [string index $target $i]} {
                incr diff
            }
            if {$diff > 1} {
                return false
            }
        }
    } else {
        if {$lensrc < $lentgt} {
            set shorter $source
            set longer  $target
            set len_short $lensrc
        } else {
            set shorter $target
            set longer  $source
            set len_short $lentgt
        }

        for {set i 0} {$i < $len_short} {incr i} {
            if {[string index $shorter $i] ne [string index $longer $i]} {
                set rest_short [string range $shorter $i end]
                set rest_long  [string range $longer [expr $i + 1] end]
                return [expr {$rest_short eq $rest_long ? true : false}]
            }
        }
    }

    return true
}

tcltest::configure -verbose {pass}
foreach case $cases {
    tcltest::test [lindex $case 2] {} {
        single_character_delta [lindex $case 0]
    } [lindex $case 1]
}

exit 0

