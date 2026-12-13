use counter::Counter;

#[test]
fn test_ex1() {
    assert_eq!(oddletters(5), 4);
}

#[test]
fn test_ex2() {
    assert_eq!(oddletters(33), 0);
}

#[test]
fn test_ex3() {
    assert_eq!(oddletters(12), 4);
}

#[test]
fn test_ex4() {
    assert_eq!(oddletters(204), 7);
}

#[test]
fn test_ex5() {
    assert_eq!(oddletters(123), 5);
}

fn oddletters(a0: u32) -> usize {
    let digits = vec![
        "zero",
        "one",
        "two",
        "three",
        "four",
        "five",
        "six",
        "seven",
        "eight",
        "nine"
    ];
    let mut c: Counter<char> = Counter::new();
    let mut a = a0;
    loop {
        let d = a % 10;
        c += digits[d as usize].chars();
        a /= 10;
        if a == 0 {
            break;
        }
    }
    c.values().filter(|x| !x.is_multiple_of(2)).count()
}
