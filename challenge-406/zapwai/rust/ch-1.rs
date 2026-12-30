fn proc(s : String) {
    println!("Input: {}", s);
    let slen = s.len();
    println!("Output: {}{}{}", s.chars().nth(0).unwrap(), slen - 2, s.chars().nth(slen-1).unwrap());
}

fn main() {
    let mut s = String::from("dig");
    proc(s);
    s = String::from("internationalization");
    proc(s);
    s = String::from("weekly");
    proc(s);
    s = String::from("perl");
    proc(s);
    s = String::from("challenge");
    proc(s);
}
