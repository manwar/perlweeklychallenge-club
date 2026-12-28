#include <iostream>
#include <string>
#include <vector>
#include <numeric>

int main( ) {
   std::cout << "Enter a word with lowercase English letters only!\n" ;
   std::string word ;
   std::cin >> word ;
   std::vector<int> positions ;
   std::string result { "false" } ;
   for ( char c : word ) 
      positions.push_back( static_cast<int>( c ) - 96 ) ;
   int len { static_cast<int>( positions.size( ) ) } ;
   for ( int i = 0 ; i < len - 1 ; i++ ) {
      int headsum { std::accumulate( positions.begin( ) , positions.begin( )
            + i + 1 , 0 ) } ;
      int tailsum { std::accumulate( positions.begin( ) + i + 1 , 
            positions.end( ) , 0) } ;
      if ( headsum == tailsum ) {
         result = "true" ;
         break ;
      }
   }
   std::cout << result << '\n' ;
   return 0 ;
}

