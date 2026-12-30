#! /bin/sh
//usr/bin/env rustc --test $0 -o ${0}x && ./${0}x --nocapture; rm -f ${0}x ; exit

#[test]
fn test_ex1() {
    assert_eq!(abbreviationmagic("dig"), "d1g");
}

#[test]
fn test_ex2() {
    assert_eq!(abbreviationmagic("internationalization"), "i18n");
}

#[test]
fn test_ex3() {
    assert_eq!(abbreviationmagic("weekly"), "w4y");
}

#[test]
fn test_ex4() {
    assert_eq!(abbreviationmagic("perl"), "p2l");
}

#[test]
fn test_ex5() {
    assert_eq!(abbreviationmagic("challenge"), "c7e");
}

fn abbreviationmagic(a: &str) -> String {
    if a.len() <= 2 {
        a.to_string()
    } else {
        let ac = a.chars().collect::<Vec<_>>();
        let mut b = String::new();
        b.push(ac[0]);
        b.push_str(&(ac.len()-2).to_string());
        b.push(ac[ac.len()-1]);
        b
    }
}
