#include <stdio.h>
#include <string.h>
#include <stdlib.h>

#define WORDLEN 20

int score(char *s) {
  char *alph = ".abcdefghijklmnopqrstuvwxyz";
  int sum = 0;
  int len = strlen(s);
  for (int i = 0; i < len; i++) {
    char letter = s[i];
    sum += strchr(alph, letter) - alph;
  }
  return sum;
}

void proc(char *str) {
  printf("Input: %s\n", str);
  int len = strlen(str);
  char *o = "false";
  for (int i = 1; i < len; i++) {
    char *pre = malloc(WORDLEN);
    pre[0] = '\0';
    strncpy(pre, str, i);
    char *post = malloc(WORDLEN);
    post[0] = '\0';
    strcpy(post, str+i);
    if (score(pre) == score(post)) {
      o = "true";
      break;
    }
  }
  printf("Output: %s\n", o);
}

int main() {
  char *str = "aa";
  proc(str);
  str= "az";
  proc(str);
  str = "fcba";
  proc(str);
  str = "aaaa";
  proc(str);
  str = "abed";
  proc(str);
}
