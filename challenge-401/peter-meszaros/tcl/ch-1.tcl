#!/usr/bin/env tclsh
#
# Task 1: Fractional Addition Substraction
# 
# Submitted by: Mohammad Sajid Anwar
# 
# You are given a string representing an expression of fraction addition and
# substraction.  Write a script that returns the calculation result of given
# expression in string format. If final result is an integer, change it to the
# format of fraction that has a denominator 1.
# 
# Example 1
# 
#     Input: $expr = "1/2+3/2"
#     Output: "2/1"
# 
#     1/2 + 3/2 => 4/2 => 2
# 
#     As specified by the rules, an integer result must be represented as a
#     fraction with denominator 1, yielding "2/1".
# 
# Example 2
# 
#     Input: $expr = "-5/2-3/2"
#     Output: "-4/1"
# 
#     -5/2 - 3/2 => -8/2 => -4 => "-4/1".
# 
# Example 3
# 
#     Input: $expr = "5/3-5/3"
#     Output: "0/1"
# 
#     5/3 - 5/3 => 0/3
#     Zero divided by any valid non-zero denominator reduces to "0/1".
# 
# Example 4
# 
#     Input: $expr = "10/10-1/10+2/5"
#     Output: "13/10"
# 
#     10/10 - 1/10 + 2/5 => 9/10 + 4/10 => 13/10.
#     13/10 is already irreducible, so the output is "13/10".
# 
# Example 5
# 
#     Input: $expr = "1/6+1/6+1/6"
#     Output: "1/2"
# 
#     1/6 + 1/6 + 1/6 => 3/6 => 1/2
# 

package require Tcl 8.6
package require tcltest

set cases {
    {{1/2+3/2}         {2/1}    "Example 1"}
    {{-5/2-3/2}        {-4/1}   "Example 2"}
    {{5/3-5/3}         {0/1}    "Example 3"}
    {{10/10-1/10+2/5}  {13/10}  "Example 4"}
    {{1/6+1/6+1/6}     {1/2}    "Example 5"}
}

proc gcd {x y} {
    while {$y != 0} {
        set tmp $y
        set y [expr $x % $y]
        set x $tmp
    }
    return $x
}

proc fractional_addition_substraction {expr} {
    regsub -all {(\d+)} $expr {\1.0} expr
    set res [expr $expr]
    if {[catch {set numden [split $res "."]}]} {
        return "0/1"
    }
    set num [lindex $numden 0]
    set frac [lindex $numden 1]
    if {$frac eq ""} {
        return "${num}/1"
    }
    set den [expr {10 ** [string length $frac]}]
    set num [expr {$num * $den + ($num < 0 ? -$frac : $frac)}]
    set g [gcd [expr {abs($num)}] $den]
    return "[expr {$num / $g}]/[expr {$den / $g}]"

}

tcltest::configure -verbose {pass}
foreach case $cases {
    tcltest::test [lindex $case 2] {} {
        fractional_addition_substraction [lindex $case 0]
    } [lindex $case 1]
}

exit 0

