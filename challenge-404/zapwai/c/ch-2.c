#include <stdio.h>
#include <string.h>

void proc(char *s){
  char *layout = "qwertyuiopasdfghjklzxcvbnm";
  printf("Input: str = %s\n", s);
  int cnt = 0;
  int prevind = 0;
  int slen = strlen(s);
  for (int i = 0; i < slen; i++) {
    char letter = s[i];
    int currind = strchr(layout, letter) - layout;
    int val = currind - prevind;
    cnt += (val > 0) ? val : -1*val;
    prevind = currind;
  }
  printf("Output: %d\n", cnt);
}

int main() {
  char *str = "top";
  proc(str);
  str = "reed";
  proc(str);
  str = "zap";
  proc(str);
  str = "qqq";
  proc(str);
  str = "wer";
  proc(str);
}
