#! /bin/sh
//usr/bin/env rustc --test $0 -o ${0}x && ./${0}x --nocapture; rm -f ${0}x ; exit

#[test]
fn test_ex1() {
    assert_eq!(lettersonlyhex("16"), "IO");
}

#[test]
fn test_ex2() {
    assert_eq!(lettersonlyhex("10"), "A");
}

#[test]
fn test_ex3() {
    assert_eq!(lettersonlyhex("2748"), "ABC");
}

#[test]
fn test_ex4() {
    assert_eq!(lettersonlyhex("4098"), "");
}

#[test]
fn test_ex5() {
    assert_eq!(lettersonlyhex("68719476735"), "FFFFFFFFF");
}

fn lettersonlyhex(a0: &str) -> String {
    let mut a = a0.parse::<u64>().unwrap();
    let mut v = Vec::new();
    loop {
        let d = a % 16;
        match d {
            10..=15 => {
                v.push((55 + d) as u8 as char);
            }
            0 => {
                v.push('O');
            }
            1 => {
                v.push('I');
            }
            _ => {
                return "".to_string();
            }
        };
        a /= 16;
        if a == 0 {
            break;
        }
    }
    v.reverse();
    v.iter().collect::<String>()
}
