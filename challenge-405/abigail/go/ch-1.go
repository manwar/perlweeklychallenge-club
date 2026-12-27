package main

import (
    "fmt"
    "bufio"
    "os"
    "strings"
)

func main () {
    reader := bufio . NewReader (os . Stdin)
    for {
        text, err := reader . ReadString ('\n')
        if (err != nil) {
            break
        }
        parts := strings . Split (strings . TrimSpace (text), ";")
        left  := [] rune (parts [0])
        right := [] rune (parts [1])
        r     := len (left) - len (right)
        if r < -1 || r > 1 {
            fmt . Printf ("false\n")
            continue
        }
        if len (left) == len (right) {
            diffs := 0
            for i, ch := range (left) {
                if ch != right [i] {
                    diffs ++
                }
            }
            if diffs == 1 {
                fmt . Printf ("true\n")
            } else {
                fmt . Printf ("false\n")
            }
            continue
        }
        if r < 1 {
            left, right = right, left
        }

        var i, j int
        for i < len (left) && j < len (right) {
            if left [i] == right [j] {
                j ++
            }
            i ++
        }
        if j == len (right) {
            fmt . Printf ("true\n")
        } else {
            fmt . Printf ("false\n")
        }
    }
}
