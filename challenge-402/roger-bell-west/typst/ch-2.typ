#let circularstringrotations(st, dir) = {
    let roll = 0
    for v in dir {
        if v.at(0) == 0 {
            roll += v.at(1)
        } else {
            roll -= v.at(1)
        }
    }
    roll = calc.rem-euclid(roll, st.len())
    let s1 = st + st
    s1.slice(roll, roll + st.len())
}

#let testresult(pass) = {
  if pass {
    text(fill: green, "Pass")
  } else {
    text(fill: red, "Fail")
  }
}

Test 1:
    #testresult(circularstringrotations("hello", ((1, 3), (0, 3))) == "hello")

Test 2:
    #testresult(circularstringrotations("abcd", ((1, 6),)) == "cdab")

Test 3:
    #testresult(circularstringrotations("coding", ((0, 4), (1, 2))) == "dingco")

Test 4:
    #testresult(circularstringrotations("planet", ((0, 11), (1, 4), (0, 2))) == "netpla")

Test 5:
    #testresult(circularstringrotations("z", ((0, 5), (1, 9))) == "z")

Test 6:
    #testresult(circularstringrotations("jubilee", ((0, 12), (1, 3), (0, 9))) == "leejubi")

