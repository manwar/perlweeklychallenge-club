#!/opt/homebrew/bin/node
 
  require ('readline')
. createInterface ({input: process . stdin})
. on              ('line', line => {
    console . log (line . replaceAll (/[aeiou]/g, ""))
  })
