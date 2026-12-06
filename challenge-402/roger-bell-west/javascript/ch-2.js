#! /usr/bin/node

"use strict"

function circularstringrotations(st, dir) {
    let roll = 0;
    for (let v of dir) {
        if (v[0] == 0) {
            roll += v[1];
        } else {
            roll -= v[1];
        }
    }
    roll %= st.length;
    while (roll < 0) {
        roll += st.length;
    }
    const s1 = st + st;
    return s1.substring(roll, roll + st.length);
}

if (circularstringrotations('hello', [[1, 3], [0, 3]]) == 'hello') {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write(" ");
if (circularstringrotations('abcd', [[1, 6]]) == 'cdab') {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write(" ");
if (circularstringrotations('coding', [[0, 4], [1, 2]]) == 'dingco') {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write(" ");
if (circularstringrotations('planet', [[0, 11], [1, 4], [0, 2]]) == 'netpla') {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write(" ");
if (circularstringrotations('z', [[0, 5], [1, 9]]) == 'z') {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write(" ");
if (circularstringrotations('jubilee', [[0, 12], [1, 3], [0, 9]]) == 'leejubi') {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write("\n");
