#!/opt/homebrew/bin/node
 
  require ('readline')
. createInterface ({input: process . stdin})
. on              ('line', line => {
    console . log ((+line) . toString (16)
                           . toUpperCase ()
                           . replaceAll ("0", "O")
                           . replaceAll ("1", "I")
                           . replace (/^.*[0-9].*$/, ""))
 
  })
