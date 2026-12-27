#let levenshteindistance(a, b) = {
    if a.len() == 0 {
        b.len()
    } else if b.len() == 0 {
        a.len()
    } else if a == b {
        0
    } else if a.slice(0, 1) == b.slice(0, 1) {
        levenshteindistance(a.slice(1), b.slice(1))
    } else {
        1 + calc.min(
            levenshteindistance(a, b.slice(1)),
            levenshteindistance(a.slice(1), b),
            levenshteindistance(a.slice(1), b.slice(1))
        )
    }
}

#let singlecharacterdelta(a, b) = {
    levenshteindistance(a, b) == 1
}

#let testresult(pass) = {
  if pass {
    text(fill: green, "Pass")
  } else {
    text(fill: red, "Fail")
  }
}

Test 1:
    #testresult(singlecharacterdelta("ab", "acb"))

Test 2:
    #testresult(singlecharacterdelta("1203", "1213"))

Test 3:
    #testresult(singlecharacterdelta("a", ""))

Test 4:
    #testresult(not singlecharacterdelta("cab", "ad"))

Test 5:
    #testresult(not singlecharacterdelta("abc", "abc"))

