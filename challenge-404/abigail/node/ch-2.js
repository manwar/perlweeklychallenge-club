#!/opt/homebrew/bin/node

let index = []
"qwertyuiopasdfghjklzxcvbnm" . split ("") . forEach ((ch, i) => {
    index [ch] = i
})
       
  require ('readline')
. createInterface ({input: process . stdin})
. on              ('line', line => {
    let distance = 0
    let pindex   = 0
    line . trim () . split ("") . forEach (ch => {
        distance += Math . abs (index [ch] - pindex)
        pindex = index [ch]
    })
    console . log (distance)
})
