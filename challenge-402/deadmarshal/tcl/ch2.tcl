#!/usr/bin/env tclsh9.0
package require Tcl 9.0
package require tcltest 2.5
namespace import ::tcltest::*

proc circular_string_rotations {str dirs} {
  set n [string length $str]
  set shift 0
  foreach pair $dirs {
    lassign $pair flag amt
    if {$flag} {
      incr shift [expr {-$amt}]
    } else {
      incr shift $amt
    }
  }
  set shift [expr {$shift % $n}]
  return [string range $str $shift end][string range $str 0 $shift-1]
}

test rotate-1 {Example 1} -body {
  circular_string_rotations hello {{1 3} {0 3}}
} -result hello

test rotate-2 {Example 2} -body {
  circular_string_rotations abcd {{1 6}}
} -result cdab

test rotate-3 {Example 3} -body {
  circular_string_rotations coding {{0 4} {1 2}}
} -result dingco

test rotate-4 {Example 4} -body {
  circular_string_rotations planet {{0 11} {1 4} {0 2}}
} -result netpla

test rotate-5 {Example 5} -body {
  circular_string_rotations z {{0 5} {1 9}}
} -result z

test rotate-6 {Example 6} -body {
  circular_string_rotations jubilee {{0 12} {1 3} {0 9}}
} -result leejubi

cleanupTests

