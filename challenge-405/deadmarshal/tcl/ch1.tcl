#!/usr/bin/env tclsh
package require tcltest 2
namespace import ::tcltest::*

proc single_character_delta {s t} {
  set m [string length $s]
  set n [string length $t]
  if {$m < $n} {return [single_character_delta $t $s]}
  if {$m - $n > 1} {return 0}
  for {set i 0} {$i < $n} {incr i} {
    if {[string index $s $i] ne [string index $t $i]} {
      set rest [string range $s $i+1 end]
      if {$m == $n} {
	return [expr {$rest eq [string range $t $i+1 end]}]
      }
      return [expr {$rest eq [string range $t $i end]}]
    }
  }
  return [expr {$m == $n + 1}]
}

test delta-1 {insertion in the middle} -body {
  single_character_delta ab acb
} -result 1

test delta-2 {one substitution} -body {
  single_character_delta 1203 1213
} -result 1

test delta-3 {deletion down to empty} -body {
  single_character_delta a ""
} -result 1

test delta-4 {more than one edit} -body {
  single_character_delta cab ad
} -result 0

test delta-5 {identical strings} -body {
  single_character_delta abc abc
} -result 0

cleanupTests

