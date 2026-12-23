#let substringcounter(a) = {
    let t = 0
    let i = 0
    while true {
        if i >= a.len() {
            break;
        }
        for j in range(i + 1, a.len() + 1).rev() {
            if a.slice(i, j).codepoints().all(x => x == a.at(i)) {
                let tx = j - i
                t += tx * (tx + 1) / 2
                i = j
                break
            }
        }
    }
    t
}
#let testresult(pass) = {
  if pass {
    text(fill: green, "Pass")
  } else {
    text(fill: red, "Fail")
  }
}

Test 1:
    #testresult(substringcounter("zzzz") == 10)

Test 2:
    #testresult(substringcounter("abcd") == 4)

Test 3:
    #testresult(substringcounter("xxyyxx") == 9)

Test 4:
    #testresult(substringcounter("bbbabbb") == 13)

Test 5:
    #testresult(substringcounter("m") == 1)

