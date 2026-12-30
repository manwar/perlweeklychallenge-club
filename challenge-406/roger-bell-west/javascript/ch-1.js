#! /usr/bin/node

"use strict"

function abbreviationmagic(a) {
    if (a.length <= 2) {
        return a;
    } else {
        const ac = a.split("");
        let b = ac[0];
        b += (ac.length - 2);
        b += ac[ac.length - 1];
        return b;
    }
}

if (abbreviationmagic('dig') == 'd1g') {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write(" ");
if (abbreviationmagic('internationalization') == 'i18n') {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write(" ");
if (abbreviationmagic('weekly') == 'w4y') {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write(" ");
if (abbreviationmagic('perl') == 'p2l') {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write(" ");
if (abbreviationmagic('challenge') == 'c7e') {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write("\n");
