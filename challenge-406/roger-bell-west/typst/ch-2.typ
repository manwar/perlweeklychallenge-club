#let equalscore(a0) = {
    let achar = str.to-unicode("a") - 1
    let a = a0.codepoints().map(x => str.to-unicode(x) - achar)
    let t = a.sum()
    if calc.rem-euclid(t, 2) != 0 {
        false
    } else {
        let r = false
        let t2 = int(t / 2)
        let ta = 0
        for c in a {
            ta += c
            if ta == t2 {
                r = true
            }
            if ta >= t2 {
                break
            }
        }
        r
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
    #testresult(equalscore("aa"))

Test 2:
    #testresult(not equalscore("az"))

Test 3:
    #testresult(equalscore("fcba"))

Test 4:
    #testresult(equalscore("aaaa"))

Test 5:
    #testresult(not equalscore("abed"))
