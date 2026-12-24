#include <iostream>
#include <string>
#include <set>

bool condition( const std::string & word ) {
   std::set<char> uniques ;
   for ( char c : word ) 
      uniques.insert( c ) ;
   return uniques.size( ) == 1 ;
}

int main( ) {
   std::cout << "Enter a word with lowercase English letters only!\n" ;
   std::string word ;
   std::cin >> word ;
   int total { static_cast<int>( word.length( ) ) } ;
   int len { total } ;
   for ( int l = 2 ; l < len + 1 ; l++ ) {
      for ( int start = 0 ; start < len - l + 1 ; start++ ) {
         if ( condition( word.substr( start , l ) ) ) {
            total++ ;
         }
      }
   }
   std::cout << total << '\n' ;
   return 0 ;
}
