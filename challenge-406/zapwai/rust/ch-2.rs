fn score(w : String) -> i32 {
    let alph = String::from("abcdefghijklmnopqrstuvwxyz");
    let wlen = w.len();
    let mut sum : i32 = 0;
    for i in 0 .. wlen {
	let n = alph.find(w.chars().nth(i).unwrap()).unwrap() as i32;
	sum += n + 1;
    }
    return sum;
}

fn proc(s : String) {
    println!("Input: {}", s);
    let mut o = "false";
    let slen = s.len();
    for i in 1 .. slen {
	let pre : String = s[0..i].to_string();
	let post : String = s[i .. slen].to_string();
	let pre_score = score(pre);
	let post_score = score(post);
	if pre_score == post_score {
	    o = "true";
	    break;
	}
    }
    println!("Output: {}", o);
}

fn main() {
    let mut s = String::from("aa");
    proc(s);
    s = String::from("az");
    proc(s);
    s = String::from("fcba");
    proc(s);
    s = String::from("aaaa");
    proc(s);
    s = String::from("abed");
    proc(s);
}
