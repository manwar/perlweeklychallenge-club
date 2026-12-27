#!/opt/homebrew/bin/node
 
  require ('readline')
. createInterface ({input: process . stdin})
. on              ('line', line => {
    let total = 0
    let cur_l = 0
    let prev  = " "
    for (let ch of line . trim ()) {
        cur_l  = prev == ch ? cur_l + 1 : 1
        total += cur_l
        prev   = ch
    }
    console . log (total)
})
