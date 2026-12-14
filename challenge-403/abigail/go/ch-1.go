package main

import (
    "fmt"
    "bufio"
    "os"
)

func main () {
    reader := bufio . NewReader (os . Stdin)
    words  := [10] string {"zero", "one", "two", "thr",   "four",
                           "five", "six", "svn", "eight", "ie"}
    for {
        text, err := reader . ReadString ('\n')
        if (err != nil) {
            break
        }
        letters := ['z' - 'a' + 1] int {}
        for i := 'a'; i <= 'z'; i ++ {
            letters [i - 'a'] = 0
        }
        for _, d := range (text) {
            if ('0' <= d && d <= '9') {
                for _, ch := range (words [d - '0']) {
                    letters [ch - 'a'] ++
                }
            }
        }
        odd := 0
        for _, c := range (letters) {
            odd += c % 2
        }
        fmt . Printf ("%d\n", odd)
    }
}

