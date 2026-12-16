#let totaldistance(a) = {
    let kbd = (:)
    for (i, c) in ("q", "w", "e", "r", "t", "y", "u", "i", "o", "p", "a", "s", "d", "f", "g", "h", "j", "k", "l", "z", "x", "c", "v", "b", "n", "m").enumerate() {
        kbd.insert(c, i)
    }
    let tot = 0
    let cl = a.codepoints()
    cl.insert(0, "q")
    for c in cl.windows(2) {
        tot += calc.abs(kbd.at(c.at(0)) - kbd.at(c.at(1)))
    }
    tot
}

#let testresult(pass) = {
  if pass {
    text(fill: green, "Pass")
  } else {
    text(fill: red, "Fail")
  }
}

Test 1:
    #testresult(totaldistance("top") == 9)

Test 2:
    #testresult(totaldistance("reed") == 14)

Test 3:
    #testresult(totaldistance("zap") == 29)

Test 4:
    #testresult(totaldistance("qqq") == 0)

Test 5:
    #testresult(totaldistance("wer") == 3)

