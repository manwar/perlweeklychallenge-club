package main

import (
    "fmt"
    "bufio"
    "os"
    // "strings"
    // "regexp"
    // "strconv"
)

func main () {
    reader := bufio . NewReader (os . Stdin)
    for {
        text, err := reader . ReadString ('\n')
        if (err != nil) {
            break
        }
        total := 0
        dir   := 1
        for _, d := range (text) {
            if '0' <= d && d <= '9' {
                total += int (d) * dir
                dir   *= -1
            }
        }

        switch total {
            case 0:  fmt . Println ("true")
            default: fmt . Println ("false")
        }
    }
}
