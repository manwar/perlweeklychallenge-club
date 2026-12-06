#let lettersonlyhex(a0) = {
    let a = int(a0)
    let v = ()
    let invalid = false
    while true {
        let d = calc.rem-euclid(a, 16)
        if d > 9 {
            v.push(str.from-unicode(55 + d))
        } else if d == 0 {
            v.push("O")
        } else if d == 1 {
            v.push("I")
        } else {
            invalid = true
        }
        a = calc.div-euclid(a, 16)
        if invalid or a == 0 {
            break
        }
    }
    if invalid {
        ""
    } else {
        v.rev().join("")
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
    #testresult(lettersonlyhex("16") == "IO")

Test 2:
    #testresult(lettersonlyhex("10") == "A")

Test 3:
    #testresult(lettersonlyhex("2748") == "ABC")

Test 4:
    #testresult(lettersonlyhex("4098") == "")

Test 5:
    #testresult(lettersonlyhex("68719476735") == "FFFFFFFFF")

