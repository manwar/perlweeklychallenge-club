use std::io ;

//slightly inspired by the Haskell solution
fn levenshtein( first : &String , second : &String ) -> usize {
   if first.len( ) == 0 {
      second.len( ) 
   }
   else {
      if second.len( ) == 0 {
         first.len( )
      }
      else {
         if first[0..1] == second[0..1] {
            let f : String = first[1..].to_string( ) ;
            let s : String = second[1..].to_string( ) ;
            levenshtein( &f , &s )
         }
         else {
            let mut lengths : Vec<usize> = Vec::new( ) ;
            let f : String = first[1..].to_string( ) ;
            let s : String = second[1..].to_string( ) ;
            lengths.push( levenshtein( &f , &s ) ) ;
            lengths.push( levenshtein( &first , &s ) ) ;
            lengths.push( levenshtein( &f , &second ) ) ;
            1 + lengths.into_iter( ).min( ).unwrap( ) 
         }
      }
   }
}

fn main( ) {
   println!("Enter a source string!") ;
   let mut firstline : String = String::new( ) ;
   io::stdin( ).read_line( &mut firstline ).unwrap( ) ;
   let first : String = firstline.trim( ).into( ) ;
   println!("Enter a target string!" ) ;
   let mut secondline : String = String::new( ) ;
   io::stdin( ).read_line( &mut secondline ).unwrap( ) ;
   let second : String = secondline.trim( ).into( ) ;
   let result : bool = {
      if first == second {
         false
      }
      else {
         levenshtein( &first , &second ) == 1 
      }
   } ;
   println!("{}" , result ) ;
}
