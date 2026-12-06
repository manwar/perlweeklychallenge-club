package main

import (
    "fmt"
    "bufio"
    "os"
    "strings"
    "regexp"
    "strconv"
)

func main () {
    reader := bufio . NewReader (os . Stdin)
    for {
        text, err := reader . ReadString ('\n')
        if (err != nil) {
            break
        }
        input, _ := strconv . Atoi (strings . TrimSpace (text))
        output   := fmt . Sprintf ("%X", input)
        output    = strings . ReplaceAll (output, "0", "O")
        output    = strings . ReplaceAll (output, "1", "I")
        if regexp . MustCompile ("[0-9]") . MatchString (output) {
            output = ""
        }
        fmt . Printf ("%s\n", output)
    }
}
