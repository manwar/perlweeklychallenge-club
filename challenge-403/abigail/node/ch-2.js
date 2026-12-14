#!/opt/homebrew/bin/node
 
  require ('readline')
. createInterface ({input: process . stdin})
. on              ('line', line => {
    let total = 0
    let dir   = 1
    line . trim ()
         . split ("")
         . forEach (ch => {total += +ch * (dir *= -1)})
    console . log (total == 0 ? "true" : "false")
  })
