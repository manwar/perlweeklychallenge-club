#include <iostream> 
#include <string>
#include <vector>


int main( ) {
   std::cout << "Enter a string with lowercase English letters only!\n" ;
   std::string word ;
   std::cin >> word ;
   std::string keyboard { "qwertyuiopasdfghjklzxcvbnm" } ;
   std::vector<int> positions ;
   for ( char c : word ) {
      positions.push_back( static_cast<int>( keyboard.find( c ) ) ) ;
   }
   int total { positions[0] } ;
   for ( int i = 0 ; i < positions.size( ) - 1  ; i++ ) 
      total += std::abs( positions[i] - positions[i + 1] ) ;
   std::cout << total << '\n' ;
   return 0 ;
}
