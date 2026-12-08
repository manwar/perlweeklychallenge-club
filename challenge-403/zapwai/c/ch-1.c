#include <stdio.h>
#include <string.h>
#include <stdlib.h>

char *engl_word(char *buf){
  char *engl[10] = { "zero", "one", "two", "three", "four", "five", "six", "seven", "eight", "nine" };
  char *s = malloc(100);
  s[0] = '\0';
  int len = strlen(buf);
  for (int i = 0; i < len; i++)
    strcat(s, engl[buf[i] - '0']);
  printf("s: %s\n", s);
  return s;
}

int odd_count(char *w) {
  int len = strlen(w);
  int f[26] = {};
  for (int i = 0; i < len; i++)
    f[w[i] - 97]++;
  int cnt = 0;
  for (int i = 0; i < 26; i++)
    if (f[i] % 2 == 1) cnt++;
  return cnt;
}

void proc(int a) {
  printf("Input: int = %d\n", a);
  char buf[50];
  sprintf(buf, "%d", a);
  char *s = engl_word(buf);
  printf("Output: %d\n", odd_count(s));
  free(s);
}

int main(){
  int a = 5;
  proc(a);
  a = 33;
  proc(a);
  a = 12;
  proc(a);
  a = 204;
  proc(a);
  a = 123;
  proc(a);
}
