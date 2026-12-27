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
        total := 0
        cur_l := 0
        prev  := ' '
        for _, ch := range (strings . TrimSpace (line)) {
            switch ch {
                case prev: cur_l ++
                default:   cur_l = 1
            }
            total += cur_l
            prev   = ch
        }
        fmt . Printf ("%d\n", total)
    }
}
