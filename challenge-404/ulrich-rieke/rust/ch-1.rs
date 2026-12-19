use std::io ;

fn main( ) {
   println!("Enter a string with lowercase English letters only!" ) ;
   let mut inline : String = String::new( ) ;
   io::stdin( ).read_line( & mut inline ).unwrap( ) ;
   let word : &str = inline.trim( ) ;
   let vowels : Vec<char> = vec!['a' , 'e' , 'i' , 'o' , 'u'] ;
   let solution : String = word.chars( ).filter( |&c| ! vowels.contains( &c ) ).collect
      ::<String>( ) ;
   println!("{:?}" , solution ) ;
}
