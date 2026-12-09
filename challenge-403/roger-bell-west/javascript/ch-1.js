#! /usr/bin/node

"use strict"

function oddletters(a) {
    const digits = ["zero",
                    "one",
                    "two",
                    "three",
                    "four",
                    "five",
                    "six",
                    "seven",
                    "eight",
                    "nine"];
    let c = new Map()
    for (let d of a.toString().split("")) {
        for (let cc of digits[d.charCodeAt(0) - 48].split("")) {
            if (c.has(cc)) {
                c.set(cc, c.get(cc) + 1);
            } else {
                c.set(cc, 1);
            }
        }
    }
    return [...c.values()].filter(x => x % 2 != 0).length
}

if (oddletters(5) == 4) {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write(" ");
if (oddletters(33) == 0) {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write(" ");
if (oddletters(12) == 4) {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write(" ");
if (oddletters(204) == 7) {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write(" ");
if (oddletters(123) == 5) {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write("\n");
