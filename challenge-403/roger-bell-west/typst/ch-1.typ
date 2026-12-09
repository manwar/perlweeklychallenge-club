#let oddletters(a) = {
    let digits = ("zero", "one", "two", "three", "four",
        "five", "six", "seven", "eight", "nine")
    let c = (:)
    for d in str(a) {
        for cc in digits.at(int(d)) {
            c.insert(cc, c.at(cc, default: 0) + 1)
        }
    }
    c.values().filter(x => calc.rem-euclid(x, 2) != 0).len()
}

#let testresult(pass) = {
  if pass {
    text(fill: green, "Pass")
  } else {
    text(fill: red, "Fail")
  }
}

Test 1:
    #testresult(oddletters(5) == 4)

Test 2:
    #testresult(oddletters(33) == 0)

Test 3:
    #testresult(oddletters(12) == 4)

Test 4:
    #testresult(oddletters(204) == 7)

Test 5:
    #testresult(oddletters(123) == 5)

