#! /bin/sh
//usr/bin/env rustc --test $0 -o ${0}x && ./${0}x --nocapture; rm -f ${0}x ; exit

#[test]
fn test_ex1() {
    assert_eq!(vowelextractor("algorithm"), "lgrthm");
}

#[test]
fn test_ex2() {
    assert_eq!(vowelextractor("uoiea"), "");
}

#[test]
fn test_ex3() {
    assert_eq!(vowelextractor("rhythms"), "rhythms");
}

#[test]
fn test_ex4() {
    assert_eq!(vowelextractor("baaabaa"), "bb");
}

#[test]
fn test_ex5() {
    assert_eq!(vowelextractor("z"), "z");
}


fn vowelextractor(a: &str) -> String {
    a.chars().filter(|x| !matches![x, 'a' | 'e' | 'i' | 'o' | 'u']).collect::<String>()
}
