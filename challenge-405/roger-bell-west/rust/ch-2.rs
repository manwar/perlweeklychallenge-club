#! /bin/sh
//usr/bin/env rustc --test $0 -o ${0}x && ./${0}x --nocapture; rm -f ${0}x ; exit

#[test]
fn test_ex1() {
    assert_eq!(substringcounter("zzzz"), 10);
}

#[test]
fn test_ex2() {
    assert_eq!(substringcounter("abcd"), 4);
}

#[test]
fn test_ex3() {
    assert_eq!(substringcounter("xxyyxx"), 9);
}

#[test]
fn test_ex4() {
    assert_eq!(substringcounter("bbbabbb"), 13);
}

#[test]
fn test_ex5() {
    assert_eq!(substringcounter("m"), 1);
}

fn substringcounter(a0: &str) -> usize {
    let mut t = 0;
    let a = a0.chars().collect::<Vec<_>>();
    let mut i = 0;
    loop {
        if i >= a0.len() {
            break;
        }
        for j in (i + 1 ..= a0.len()).rev() {
            if a[i..j].iter().all(|x| *x == a[i]) {
                let tx = j - i;
                t += tx * (tx + 1) / 2;
                i = j;
                break;
            }
        }
    }
    t
}
