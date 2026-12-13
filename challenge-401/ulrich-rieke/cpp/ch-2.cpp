#include <iostream>
#include <string>
#include <map>
#include <algorithm>
#include <vector>
#include <numeric>

std::vector<std::string> select(  std::string word ) {
   static std::vector<std::string> numberwords { "zero" , "one" , 
      "two" , "three" , "four" , "five" , "six" , "seven" , 
      "eight" , "nine" } ;
   std::vector<std::string> selected ;
   for ( auto w : numberwords ) {
      if ( std::all_of( word.begin( ) , word.end( ) , [w]( char c ) {
               return std::find( w.begin( ) , w.end( ) , c ) != w.end( ) ;
               }) ) {
         selected.push_back( w ) ;
      }
   }
   return selected ;
}

void removeLetters( std::string & total , std::string part ) {
   auto found = total.find( part ) ;
   if ( found != std::string::npos ) {
      total.replace( found , part.length( ) , "" ) ;
   }
   else {
      for ( char c : part ) {
         auto found = total.find( c ) ;
         total.replace( found , 1 , "" ) ;
      }
   }
}

int main( ) {
   std::cout << "Enter a number string!\n" ;
   std::string numberstring ;
   std::cin >> numberstring ;
   std::vector<int> numbers( 10 ) ;
   std::iota( numbers.begin( ) , numbers.end( ) , 0 ) ;
   std::vector<std::string> words { "zero" , "one" , "two" , "three" , 
      "four" , "five" , "six" , "seven" , "eight" , "nine" } ;
   std::map<std::string , int> correlations ;
   for ( int i = 0 ; i < static_cast<int>(words.size( )) ; i++ ) {
      correlations[words[i]] = i ;
   }
   std::vector<char> markers { 'w' , 'u' , 'x' , 'g' , 'z' } ;
   std::vector<std::string> marked_words { "two" , "four" , "six" , 
      "eight" , "zero" } ;
   std::map<char , std::string> uniques ;
   for ( int i = 0 ; i < markers.size( ) ; i++ ) 
      uniques[markers[i]] = marked_words[i] ;
   std::vector<int> nums ;
   for ( auto p : uniques ) {
      auto found = numberstring.find( p.first ) ;
      if ( found != std::string::npos ) {
         int howmany = std::count( numberstring.begin( ) , numberstring.end( ) , 
               p.first ) ;
         int currentNum = std::find_if(correlations.begin( ) , correlations.end( ) ,
               [p] ( const auto pa ) { return pa.first == p.second ; } )->second ;
         for ( int i = 0 ; i < howmany ; i++ ) {
            nums.push_back( currentNum ) ;
            removeLetters( numberstring , p.second ) ;
         }
      }
   }
   while ( numberstring.length( ) > 0 ) {
      int howmany = 1 ;
      auto sels { select( numberstring.substr( 0 , howmany ) ) } ;
      while ( sels.size( ) > 1 ) {
         howmany++ ;
         sels = select( numberstring.substr( 0 , howmany ) ) ;
      }
      auto found = std::find_if( correlations.begin( ) , correlations.end( ) , 
            [sels]( const auto pa ) { return pa.first == sels[0] ; } ) ;
      nums.push_back( found->second) ;
      removeLetters( numberstring , found->first ) ;
   }
   std::sort( nums.begin( ) , nums.end( )) ;
   std::string output ;
   for ( int i : nums ) {
      output.append( std::to_string( i ) ) ;
   }
   std::cout << output << '\n' ;
   return 0 ;
}
