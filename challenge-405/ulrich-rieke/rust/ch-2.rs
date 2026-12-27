use std::io ;
use std::collections::HashSet ;

fn condition( substring : &str ) -> bool {
   let mut characters : HashSet<char> = HashSet::new( ) ;
   for c in substring.chars( ) {
      characters.insert( c ) ;
   }
   characters.len( ) == 1 
}

fn main( ) {
   println!("Enter a string with lowercase English letters only!") ;
   let mut inline : String = String::new( ) ;
   io::stdin( ).read_line( &mut inline ).unwrap( ) ;
   let word : &str = inline.trim( ) ;
   let trimmed : String = word.into( ) ;
   let mut total : usize = word.chars( ).count( ) ;
   let len : usize = total ;
   for l in 2..len + 1 {
      for start in 0..len - l + 1 {
         if condition( &trimmed[start..start + l] ) {
            total += 1 ;
         }
      }
   }
   println!("{}" , total ) ;
}



