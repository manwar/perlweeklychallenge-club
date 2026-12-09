#! /usr/bin/node

"use strict"

function balancednumber(a) {
    let tot = 0;
    for (let d of a.split("")) {
        tot = -tot + d.charCodeAt(0) - 48;
    }
    return tot == 0;
}

if (balancednumber('11')) {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write(" ");
if (balancednumber('4202')) {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write(" ");
if (!balancednumber('25')) {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write(" ");
if (!balancednumber('937186')) {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write(" ");
if (balancednumber('998877')) {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write("\n");
