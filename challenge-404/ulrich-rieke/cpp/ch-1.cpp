#include <iostream>
#include <string>

int main( ) {
   std::cout << "Enter a word with lowercase English letters only!\n" ;
   std::string word ;
   std::cin >> word ;
   std::string vowels { "aeiou" } ;
   std::string result ;
   for ( char c : word ) {
      if (vowels.find( c ) == std::string::npos) 
         result.push_back( c ) ;
   }
   if ( result.length( ) > 0 ) {
      std::cout << result ;
   }
   else {
      std::cout << "\"\"" ;
   }
   std::cout << '\n' ;
   return 0 ;
}
