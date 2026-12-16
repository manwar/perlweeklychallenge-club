use std::io ;

fn main() {
    println!("Enter a string with lowercase English letters!");
    let mut inline : String = String::new( ) ;
    io::stdin( ).read_line( &mut inline ).unwrap( ) ;
    let word : &str = inline.trim( ) ;
    let keyboard : &str = "qwertyuiopasdfghjklzxcvbnm" ;
    let mut distances : Vec<usize> = Vec::new( ) ;
    for pos in 0..word.chars( ).count( ) {
       distances.push( keyboard.chars( ).position( |c| c == word.chars( ).nth(
                   pos ).unwrap( ) ).unwrap( )) ;
    }
    let mut total : usize = distances[0] ;
    for i in 0..distances.len( ) - 1 {
       total += distances[i].abs_diff( distances[i + 1] ) ;
    }
    println!("{}" , total ) ;
}
