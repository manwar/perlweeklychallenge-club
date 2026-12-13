use std::io ;
use std::collections::HashMap ;

fn find_suitable_numbers( lettercombi : &str ) -> Vec<&str> {
   let numberwords : Vec<&str> = vec!["zero" , "one" , "two" , "three" , 
       "four" , "five" , "six" , "seven" , "eight" , "nine" ] ;
   let selected : Vec<&str> = numberwords.into_iter( ).filter( |s| {
      lettercombi.chars( ).all( |c| {
            s.chars( ).position( |l| l == c ).is_some( )
        })
      }).collect( ) ;
   selected
}

fn remove_letters( received : &String , word : &str ) -> String {
   let mut local_string : String = received.clone( ) ;
   match local_string.find( word ) {
      Some( pos ) => {
         let l = word.chars( ).count( ) ;
         for _ in 0..l {
            local_string.remove( pos ) ;
         } 
      } , 
      None => {     
         for c in word.chars( ) {
            let pos : usize = local_string.chars( ).position( |d|  d == c ).unwrap( ) ;
            local_string.remove( pos ) ;
         } 
      }
   } ;
   local_string
}

fn main() {
    println!("Enter a number string!");
    let mut inline : String = String::new( ) ;
    io::stdin( ).read_line( &mut inline ).unwrap( ) ;
    let mut input : String = inline.trim( ).into( ) ;
    let num_words : HashMap<&str , u8> = HashMap::from([("zero" , 0) , 
          ("one" , 1) , ("two" , 2) , ("three" , 3 ) , ("four" , 4 ) , 
          ("five" , 5 ) , ("six" , 6 ) , ("seven" , 7 ) , ( "eight" , 8 ) ,
          ("nine" , 9 )] ) ;
    let uniques : HashMap<char , &str> = HashMap::from( [('w' , "two") , 
         ('u' , "four") , ('x' , "six") , ('g' , "eight" ) , ('z' , 
            "zero") ] ) ;
    let mut numbers_found : Vec<u8> = Vec::new( ) ;
    while input.chars( ).any( |c| uniques.contains_key( &c ) ) {
       let found : usize = input.chars( ).position( |c| uniques.
             contains_key( &c )).unwrap( ) ;
       let letter : char = input.chars( ).nth( found ).unwrap( ) ;
       let howmany : usize = input.chars( ).filter( |&c| c == letter ).count( ) ;
       let wd : &str = uniques.get( &letter ).unwrap( ) ;
       let num : u8 = *num_words.get( &wd ).unwrap( ) ;
       for _ in 0..howmany {
          numbers_found.push( num ) ;
          input = remove_letters( &input , wd ) ;
       }
    }
    while input.len( ) > 0 {
       let mut howmany : usize = 1 ;
       let mut sels : Vec<&str> = find_suitable_numbers( &input[0..howmany] ) ;
       while sels.len( ) > 1 {
          howmany += 1 ;
          sels = find_suitable_numbers( &input[0..howmany] ) ;
       }
       let num : u8 = *num_words.get( &sels[0] ).unwrap( ) ;
       numbers_found.push( num ) ;
       input = remove_letters( &input , sels[0] ) ;
    }
    numbers_found.sort( ) ;
    let mut output : String = String::new( ) ;
    for i in numbers_found {
       let st : String = i.to_string( ) ;
       output.push_str( &st[..] ) ;
    }
    println!("{:?}" , output ) ;
}
