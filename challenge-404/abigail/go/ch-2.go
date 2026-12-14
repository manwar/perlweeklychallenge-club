package main

import (
    "fmt"
    "bufio"
    "os"
    "math"
    "strings"
)

func main () {
    order := "qwertyuiopasdfghjklzxcvbnm";
    var index ['z' - 'a' + 1] int;
    for i, ch := range (order) {
        index [ch - 'a'] = i
    }

    reader := bufio . NewReader (os . Stdin)
    for {
        text, err := reader . ReadString ('\n')
        if (err != nil) {
            break
        }
        distance := 0
        pindex   := 0
        for _, ch := range (strings . TrimSpace (text)) {
            cindex   := index [ch - 'a']
            distance += (int) (math . Abs ((float64) (cindex - pindex)))
            pindex    = cindex
        }
        fmt . Printf ("%d\n", distance)
    }
}
