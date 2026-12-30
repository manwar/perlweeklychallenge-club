#include <iostream>
#include <string>
using namespace std;

void proc(string s) {
  cout << "Input: " << s << "\n";
  int len = s.size();
  cout << "Output: " << s[0] << len - 2 << s[len-1] << "\n";
}

int main() {
  string s = "dig";
  proc(s);
  s = "internationalization";
  proc(s);
  s = "weekly";
  proc(s);
  s = "perl";
  proc(s);
  s = "challenge";
  proc(s);
}
