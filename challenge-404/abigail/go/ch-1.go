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
        for _, ch := range (text) {
            switch (ch) {
                case 'a':
                case 'e':
                case 'i':
                case 'o':
                case 'u':
                default: fmt . Printf ("%c", ch)
            }
        }
    }
}
