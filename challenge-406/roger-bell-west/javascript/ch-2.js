#! /usr/bin/node

"use strict"

function equalscore(a0) {
    const achar = 'a'.charCodeAt(0) - 1;
    const a = a0.split("").map(x => x.charCodeAt(0) - achar);
    const t = a.reduce((x, y) => x + y);
    if (t % 2 != 0) {
        return false;
    }
    const t2 = t / 2;
    let ta = 0;
    for (let c of a) {
        ta += c;
        if (ta == t2) {
            return true;
        }
        if (ta > t2) {
            break;
        }
    }
    return false;
}

if (equalscore('aa')) {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write(" ");
if (!equalscore('az')) {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write(" ");
if (equalscore('fcba')) {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write(" ");
if (equalscore('aaaa')) {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write(" ");
if (!equalscore('abed')) {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write("\n");
