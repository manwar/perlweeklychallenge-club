#! /bin/sh
//usr/bin/env rustc --test $0 -o ${0}x && ./${0}x --nocapture; rm -f ${0}x ; exit

#[test]
fn test_ex1() {
    assert_eq!(balancednumber("11"), true);
}

#[test]
fn test_ex2() {
    assert_eq!(balancednumber("4202"), true);
}

#[test]
fn test_ex3() {
    assert_eq!(balancednumber("25"), false);
}

#[test]
fn test_ex4() {
    assert_eq!(balancednumber("937186"), false);
}

#[test]
fn test_ex5() {
    assert_eq!(balancednumber("998877"), true);
}

fn balancednumber(a: &str) -> bool {
    let mut tot = 0i32;
    for d in a.chars() {
        tot = -tot + (d.to_digit(10).unwrap() as i32);
    }
    tot == 0
}
