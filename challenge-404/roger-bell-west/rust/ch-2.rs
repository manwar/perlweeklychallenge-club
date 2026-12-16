#! /bin/sh
//usr/bin/env rustc --test $0 -o ${0}x && ./${0}x --nocapture; rm -f ${0}x ; exit

use std::collections::HashMap;

#[test]
fn test_ex1() {
    assert_eq!(totaldistance("top"), 9);
}

#[test]
fn test_ex2() {
    assert_eq!(totaldistance("reed"), 14);
}

#[test]
fn test_ex3() {
    assert_eq!(totaldistance("zap"), 29);
}

#[test]
fn test_ex4() {
    assert_eq!(totaldistance("qqq"), 0);
}

#[test]
fn test_ex5() {
    assert_eq!(totaldistance("wer"), 3);
}

fn totaldistance(a: &str) -> usize {
    let mut kbd = HashMap::new();
    for (i, c) in [
        'q', 'w', 'e', 'r', 't', 'y', 'u', 'i', 'o', 'p',
        'a', 's', 'd', 'f', 'g', 'h', 'j', 'k', 'l',
        'z', 'x', 'c', 'v', 'b', 'n', 'm'
    ].iter().enumerate() {
        kbd.insert(*c, i as isize);
    }
    let mut tot = 0;
    let mut cl = vec!['q'];
    cl.append(&mut a.chars().collect::<Vec<_>>());
    for c in cl.windows(2) {
        tot += (kbd[&c[0]] - kbd[&c[1]]).abs();
    }
    tot as usize
}
