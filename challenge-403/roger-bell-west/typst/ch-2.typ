#let balancednumber(a) = {
    let tot = 0
    for d in a {
        tot = -tot + int(d)
    }
    tot == 0
}

#let testresult(pass) = {
  if pass {
    text(fill: green, "Pass")
  } else {
    text(fill: red, "Fail")
  }
}

Test 1:
    #testresult(balancednumber("11"))

Test 2:
    #testresult(balancednumber("4202"))

Test 3:
    #testresult(not balancednumber("25"))

Test 4:
    #testresult(not balancednumber("937186"))

Test 5:
    #testresult(balancednumber("998877"))

