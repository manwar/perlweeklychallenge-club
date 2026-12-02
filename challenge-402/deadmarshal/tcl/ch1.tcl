#!/usr/bin/env tclsh9.0

package require tcl 9.0
package require tcltest 2.5
namespace import ::tcltest::*

proc letters_only_hex {n} {
  set s [string map {1 I 0 O} [format %X $n]]
  if {[regexp {\d} $s]} {
    return ""
  }
  return $s
}

test hex-1 {Example 1} -body { letters_only_hex 16   } -result IO
test hex-2 {Example 2} -body { letters_only_hex 10   } -result A
test hex-3 {Example 3} -body { letters_only_hex 2748 } -result ABC
test hex-4 {Example 4} -body { letters_only_hex 4098 } -result {}

cleanupTests

