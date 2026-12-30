#! /bin/sh
//usr/bin/env rustc --test $0 -o ${0}x && ./${0}x --nocapture; rm -f ${0}x ; exit

#[test]
fn test_ex1() {
    assert_eq!(equalscore("aa"), true);
}

#[test]
fn test_ex2() {
    assert_eq!(equalscore("az"), false);
}

#[test]
fn test_ex3() {
    assert_eq!(equalscore("fcba"), true);
}

#[test]
fn test_ex4() {
    assert_eq!(equalscore("aaaa"), true);
}

#[test]
fn test_ex5() {
    assert_eq!(equalscore("abed"), false);
}

fn equalscore(a0: &str) -> bool {
    let achar = 'a' as u32 - 1;
    let a = a0.chars().map(|x| x as u32 - achar).collect::<Vec<_>>();
    let t: u32 = a.iter().sum();
    if !t.is_multiple_of(2) {
        return false;
    }
    let t2 = t / 2;
    let mut ta = 0;
    for c in a {
        ta += c;
        if ta == t2 {
            return true;
        }
        if ta > t2 {
            break;
        }
    }
    false
}
