#!/opt/homebrew/bin/node

let words = ["zero", "one", "two", "thr",   "four",
             "five", "six", "svn", "eight", "ie"]
 
  require ('readline')
. createInterface ({input: process . stdin})
. on              ('line', line => {
    let letters = []
    let odds    = 0
    line . replaceAll (/[0-9]/g, (x) => words [+x])
         . split ("")
         . forEach (ch => {letters [ch] ||= 0; letters [ch] ++})
    for (key in letters) {odds += letters [key] % 2}
    console . log (odds)
  })
