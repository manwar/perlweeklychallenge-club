#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void proc(char *str) {
  printf("Input: %s\n", str);
  int len = strlen(str) - 2;
  if (len < 0) {
    printf("Output: %s\n", str);
  } else {
    printf("Output: %c%d%c\n", str[0], len, str[len+1]);
  }
}

int main() {
  char *str = "dig";
  proc(str);
  str= "internationalization";
  proc(str);
  str = "weekly";
  proc(str);
  str = "perl";
  proc(str);
  str = "challenge";
  proc(str);
}
