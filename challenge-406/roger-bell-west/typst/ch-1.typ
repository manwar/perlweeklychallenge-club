#let abbreviationmagic(a) = {
    if a.len() <= 2 {
        a
    } else {
        a.first() + str(a.len() - 2) + a.last()
    }
}

#let testresult(pass) = {
  if pass {
    text(fill: green, "Pass")
  } else {
    text(fill: red, "Fail")
  }
}

Test 1:
    #testresult(abbreviationmagic("dig") == "d1g")

Test 2:
    #testresult(abbreviationmagic("internationalization") == "i18n")

Test 3:
    #testresult(abbreviationmagic("weekly") == "w4y")

Test 4:
    #testresult(abbreviationmagic("perl") == "p2l")

Test 5:
    #testresult(abbreviationmagic("challenge") == "c7e")

