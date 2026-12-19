#! /usr/bin/node

"use strict"

function vowelextractor(a) {
    return a.split("").filter(x => x != 'a' && x != 'e' && x != 'i' && x != 'o' && x != 'u').join("");
}

if (vowelextractor('algorithm') == 'lgrthm') {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write(" ");
if (vowelextractor('uoiea') == '') {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write(" ");
if (vowelextractor('rhythms') == 'rhythms') {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write(" ");
if (vowelextractor('baaabaa') == 'bb') {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write(" ");
if (vowelextractor('z') == 'z') {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write("\n");
