#!/usr/bin/env tclsh
package require tcltest 2
namespace import ::tcltest::*

proc substring_counter {s} {
  set sum 0
  set run 0
  set prev ""
  foreach c [split $s ""] {
    if {$c eq $prev} {
      incr run
    } else {
      set run 1
    }
    incr sum $run
    set prev $c
  }
  return $sum
}

test counter-1 {single long run} -body {
  substring_counter zzzz
} -result 10

test counter-2 {no repeats} -body {
  substring_counter abcd
} -result 4

test counter-3 {several equal runs} -body {
  substring_counter xxyyxx
} -result 9

test counter-4 {runs of different lengths} -body {
  substring_counter bbbabbb
} -result 13

test counter-5 {single character} -body {
  substring_counter m
} -result 1

cleanupTests

