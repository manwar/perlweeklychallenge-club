use std::io ;

fn main( ) {
   println!("Enter a word with lowercase English letters only!" ) ;
   let mut inline : String = String::new( ) ;
   io::stdin( ).read_line( &mut inline ).unwrap( ) ;
   let word : &str = inline.trim( ) ;
   let letter_pos : Vec<usize> = word.chars( ).map( |c| (c as usize) - 
         96 ).collect( ) ;
   let mut result : bool = false ;
   for i in 0..letter_pos.len( ) {
      let head_sum : usize = letter_pos.iter( ).take( i ).sum::<usize>( ) ;
      let tail_sum : usize = letter_pos.iter().skip( i ).sum::<usize>( ) ;
      if head_sum == tail_sum {
         result = true ;
         break ;
      }
   }
   println!("{}" , result ) ;
}
