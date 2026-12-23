#! /usr/bin/node

"use strict"

function all(tab, func) {
    for (let v of tab) {
        if (!func(v)) {
            return false;
        }
    }
    return true;
}

function substringcounter(a) {
    let t = 0;
    let i = 0;
    while (i < a.length) {
        for (let j = a.length; j >= i + 1; j--) {
            if (all(a.slice(i, j), function(x) { return x == a[i]; })) {
                const tx = j - i;
                t += tx * (tx + 1) / 2;
                i = j;
                break;
            }
        }
    }
    return t;
}

if (substringcounter('zzzz') == 10) {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write(" ");
if (substringcounter('abcd') == 4) {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write(" ");
if (substringcounter('xxyyxx') == 9) {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write(" ");
if (substringcounter('bbbabbb') == 13) {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write(" ");
if (substringcounter('m') == 1) {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write("\n");
