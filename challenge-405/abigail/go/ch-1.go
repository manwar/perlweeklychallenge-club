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
        line, err := reader . ReadString ('\n')
        if (err != nil) {
            break
        }
        parts  := strings . Split (strings . TrimSpace (line), ";")
        source := [] rune (parts [0])
        target := [] rune (parts [1])
        r      := len (source) - len (target)
        if r < -1 || r > 1 {
            fmt . Printf ("false\n")
            continue
        }
        if r == 0 {
            diffs := 0
            for i, ch := range (source) {
                if ch != target [i] {
                    diffs ++
                }
            }
            switch diffs {
                case 1:  fmt . Printf ("true\n")
                default: fmt . Printf ("false\n")
            }
            continue
        }
        if r < 0 {
            source, target = target, source
        }

        j := 0
        for i := 0; i < len (source) && j < len (target); i ++ {
            if source [i] == target [j] {
                j ++
            }
        }
        switch j {
            case len (target): fmt . Printf ("true\n")
            default:           fmt . Printf ("false\n")
        }
    }
}
