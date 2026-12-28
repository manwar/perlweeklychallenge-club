#include <iostream>
#include <string>

int main( ) {
   std::cout << "Enter a word with lowercase English letters only!\n" ;
   std::string word ;
   std::cin >> word ;
   int l { static_cast<int>( word.length( ) ) } ;
   if ( l <= 2 ) {
      std::cout << word << '\n' ;
   }
   else {
      std::string in_between { std::to_string( l - 2 ) } ;
      std::string result { word.substr( 0 , 1 ).append( in_between ) } ;
      result = result.append( word.substr( l - 1 , 1 ) ) ;
      std::cout << result << '\n' ;
   }
   return 0 ;
}
