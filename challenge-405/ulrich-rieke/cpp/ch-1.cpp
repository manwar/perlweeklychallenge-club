#include <iostream>
#include <string>
#include <algorithm>
#include <vector>

int levenshtein( const std::string & first , const std::string & second ) {
   if ( first.length( ) == 0 ) {
      return static_cast<int>( second.length( ) ) ;
   }
   else {
      if ( second.length( ) == 0 ) {
         return static_cast<int>( first.length( ) ) ;
      }
      else {
         if ( first.substr( 0 , 1 ) == second.substr( 0 , 1 ) ) {
            return levenshtein( first.substr( 1 ) , second.substr( 1 ) ) ;
         }
         else {
            std::vector<int> lengths ;
            lengths.push_back( levenshtein( first.substr( 1 ) , second.
                     substr( 1 ) )) ;
            lengths.push_back( levenshtein( first , second.substr( 1 ))) ;
            lengths.push_back( levenshtein( first.substr( 1 ) , second ) ) ;
            return 1 + *std::min_element( lengths.begin( ) , lengths.end( ) ) ;
         }
      }
   }
}

int main( ) {
   std::cout << "Enter a source string!\n" ;
   std::string source , target ;
   std::getline( std::cin , source ) ;
   std::cout << "Enter a target string!\n" ;
   std::getline( std::cin , target ) ;
   std::cout << std::boolalpha << ( levenshtein( source , target ) == 1 ) << 
      '\n' ;
   return 0 ;
}

