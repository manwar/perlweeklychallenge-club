#! /bin/sh
//usr/bin/env rustc --test $0 -o ${0}x && ./${0}x --nocapture; rm -f ${0}x ; exit

#[test]
fn test_ex1() {
    assert_eq!(circularstringrotations("hello", vec![vec![1, 3], vec![0, 3]]), "hello");
}

#[test]
fn test_ex2() {
    assert_eq!(circularstringrotations("abcd", vec![vec![1, 6]]), "cdab");
}

#[test]
fn test_ex3() {
    assert_eq!(circularstringrotations("coding", vec![vec![0, 4], vec![1, 2]]), "dingco");
}

#[test]
fn test_ex4() {
    assert_eq!(circularstringrotations("planet", vec![vec![0, 11], vec![1, 4], vec![0, 2]]), "netpla");
}

#[test]
fn test_ex5() {
    assert_eq!(circularstringrotations("z", vec![vec![0, 5], vec![1, 9]]), "z");
}

#[test]
fn test_ex6() {
    assert_eq!(circularstringrotations("jubilee", vec![vec![0, 12], vec![1, 3], vec![0, 9]]), "leejubi");
}

fn circularstringrotations(st: &str, dir: Vec<Vec<i32>>) -> String {
    let mut roll = 0;
    for v in dir {
        if v[0] == 0 {
            roll += v[1];
        } else {
            roll -= v[1];
        }
    }
    let rollu = roll.rem_euclid(st.len() as i32) as usize;
    let mut s1 = st.chars().collect::<Vec<_>>();
    s1.append(&mut s1.clone());
    s1[rollu..rollu + st.len()].iter().collect::<String>()
}
