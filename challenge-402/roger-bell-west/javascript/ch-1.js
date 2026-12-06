#! /usr/bin/node

"use strict"

function lettersonlyhex(a0) {
    let a = parseInt(a0, 10);
    let v = [];
    while (true) {
        const d = a % 16;
        if (d >= 10) {
            v.unshift(String.fromCharCode(55 + d));
        } else if (d == 0) {
            v.unshift('O');
        } else if (d == 1) {
            v.unshift('I');
        } else {
            return "";
        }
        a = Math.floor(a / 16);
        if (a == 0) {
            break;
        }
    }
    return v.join("");
}

if (lettersonlyhex('16') == 'IO') {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write(" ");
if (lettersonlyhex('10') == 'A') {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write(" ");
if (lettersonlyhex('2748') == 'ABC') {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write(" ");
if (lettersonlyhex('4098') == '') {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write(" ");
if (lettersonlyhex('68719476735') == 'FFFFFFFFF') {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write("\n");
