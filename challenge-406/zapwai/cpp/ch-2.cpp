#include <iostream>
#include <string>

using namespace std;

int score(string w) {
  string alph = "abcdefghijklmnopqrstuvwxyz";
  int len = w.size();
  int sum = 0;
  for (int i = 0; i < len; i++) {
    sum += alph.find(w[i]) + 1;
  }
  return sum;
}

void proc(string s) {
  cout << "Input: " << s << endl;
  string o = "false";
  int len = s.size();
  for (int i = 1; i <= len - 1; i++) {
    string pre = s.substr(0, i);
    string post = s.substr(i);

    int pre_score = score(pre);
    int post_score = score(post);
    if (pre_score == post_score) {
      o = "true";
      break;
    }
  }
  cout << "Output: " << o << endl;
}

int main() {
  string s = "aa";
  proc(s);
  s = "az";
  proc(s);
  s = "fcba";
  proc(s);
  s = "aaaa";
  proc(s);
  s = "abed";
  proc(s);
}
