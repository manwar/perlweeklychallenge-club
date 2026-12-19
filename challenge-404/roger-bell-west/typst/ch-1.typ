#let vowelextractor(a) = {
    let b = ""
    for c in a.codepoints() {
        if c != "a" and c != "e" and c != "i" and c != "o" and c != "u" {
            b += c
        }
    }
    b
}

#let testresult(pass) = {
  if pass {
    text(fill: green, "Pass")
  } else {
    text(fill: red, "Fail")
  }
}

Test 1:
    #testresult(vowelextractor("algorithm") == "lgrthm")

Test 2:
    #testresult(vowelextractor("uoiea") == "")

Test 3:
    #testresult(vowelextractor("rhythms") == "rhythms")

Test 4:
    #testresult(vowelextractor("baaabaa") == "bb")

Test 5:
    #testresult(vowelextractor("z") == "z")

