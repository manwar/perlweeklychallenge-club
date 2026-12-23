#! /bin/sh
//usr/bin/env rustc --test $0 -o ${0}x && ./${0}x --nocapture; rm -f ${0}x ; exit

#[test]
fn test_ex1() {
    assert_eq!(singlecharacterdelta("ab", "acb"), true);
}

#[test]
fn test_ex2() {
    assert_eq!(singlecharacterdelta("1203", "1213"), true);
}

#[test]
fn test_ex3() {
    assert_eq!(singlecharacterdelta("a", ""), true);
}

#[test]
fn test_ex4() {
    assert_eq!(singlecharacterdelta("cab", "ad"), false);
}

#[test]
fn test_ex5() {
    assert_eq!(singlecharacterdelta("abc", "abc"), false);
}

fn levenshtein_distance(word1: &str, word2: &str) -> usize {
    let w1 = word1.chars().collect::<Vec<_>>();
    let w2 = word2.chars().collect::<Vec<_>>();
    
    let word1_length = w1.len() + 1;
    let word2_length = w2.len() + 1;
    
    let mut matrix = vec![vec![0; word1_length]; word2_length];
    
    for i in 1..word1_length { matrix[0][i] = i; }
    for j in 1..word2_length { matrix[j][0] = j; }
    
    for j in 1..word2_length {
        for i in 1..word1_length {
            matrix[j][i] = if w1[i-1] == w2[j-1] {
                matrix[j-1][i-1]
            } else {
                1 + [
                    matrix[j][i-1],
                    matrix[j-1][i],
                    matrix[j-1][i-1]
                ].iter().min().unwrap()
            };
        }
    }
    matrix[word2_length-1][word1_length-1]
}

fn singlecharacterdelta(a: &str, b: &str) -> bool {
    levenshtein_distance(a, b) == 1
}
