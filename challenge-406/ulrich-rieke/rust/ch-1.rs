use std::io ;

fn main( ) {
   println!("Enter a word with lowercase English letters only!" ) ;
   let mut inline : String = String::new( ) ;
   io::stdin( ).read_line( &mut inline ).unwrap( ) ;
   let word : &str = inline.trim( ) ;
   let l : usize = word.chars( ).count( ) ;
   if l <= 2 {
      println!("{}" , word ) ;
   }
   else {
      let in_between : String = (l - 2).to_string( ) ;
      let mut result : String = String::new( ) ;
      result.push( word.chars( ).nth( 0 ).unwrap( ) ) ;
      result.push_str( &in_between[..] ) ;
      result.push( word.chars( ).nth( l - 1 ).unwrap( ) ) ;
      println!("{:?}" , result ) ;
   }
}
