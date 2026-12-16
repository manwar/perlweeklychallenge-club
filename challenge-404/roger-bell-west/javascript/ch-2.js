#! /usr/bin/node

"use strict"

function windows(a, size, offset) {
    let out = [];
    for (let i = 0; i <= a.length - size; i += offset) {
        let w = [];
        for (let j = 0; j < size; j++) {
            if (i + j < a.length) {
                w.push(a[i + j]);
            }
        }
        out.push(w);
    }
    return out;
}

function totaldistance(a) {
    var kbd = new Map;
    [
              'q', 'w', 'e', 'r', 't', 'y', 'u', 'i', 'o', 'p',
              'a', 's', 'd', 'f', 'g', 'h', 'j', 'k', 'l',
              'z', 'x', 'c', 'v', 'b', 'n', 'm'
    ].forEach((c, i) => {
        
        kbd.set(c, i);
    });
    var tot = 0;
    var cl = a.split("");
    cl.unshift('q');
    for (let c of windows(cl, 2, 1)) {
        tot += Math.abs(kbd.get(c[0]) - kbd.get(c[1]));
    }
    return tot;
}

if (totaldistance('top') == 9) {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write(" ");
if (totaldistance('reed') == 14) {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write(" ");
if (totaldistance('zap') == 29) {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write(" ");
if (totaldistance('qqq') == 0) {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write(" ");
if (totaldistance('wer') == 3) {
  process.stdout.write("Pass");
} else {
  process.stdout.write("FAIL");
}
process.stdout.write("\n");
