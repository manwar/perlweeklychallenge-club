#include <stdio.h>
#include <string.h>
#include <stdlib.h>

char *rot_left(char *s, int n){
  int slen = strlen(s);
  char *o = malloc(slen + 1);
  o[slen] = '\0';
  strcpy(o,s);
  while (n > 0) {
    n--;
    char let = o[0];
    for (int i = 0; i < slen - 1; i++)
      o[i] = o[i+1];
    o[slen - 1] = let;
  }
  return o;
}

char *rot_right(char *s, int n){
  int slen = strlen(s);
  char *o = malloc(slen + 1);
  o[slen] = '\0';
  strcpy(o,s);
  while (n > 0) {
    n--;
    char let = o[slen - 1];
    for (int i = slen - 2; i >= 0; i--)
      o[i + 1] = o[i];
    o[0] = let;
  }
  return o;
}

void proc(char *s, int m, int dir[m][2]) {
  printf("Input: s = %s\n\tdirections = ", s);
  for (int i = 0; i < m; i++)
    printf("[%d, %d] ", dir[i][0], dir[i][1]);
  printf("\n");
  char *out = malloc(strlen(s)+1);
  strcpy(out, s);
  for (int i = 0; i < m; i++) {
    int d = dir[i][0];
    int n = dir[i][1];
    out = (d == 0) ? rot_left(out, n) : rot_right(out, n);
  }
  printf("Output: %s\n", out);
}

int main() {
  char *str = "hello";
  int directions[2][2] = {{1,3}, {0,3}};
  proc(str, 2, directions);
  str = "abcd";
  int directions2[1][2] = {{1, 6}};
  proc(str, 1, directions2);
  str = "coding";
  int directions3[2][2] = {{0, 4}, {1, 2}};
  proc(str, 2, directions3);
  str = "planet";
  int directions4[3][2] = {{0, 11}, {1, 4}, {0, 2}};
  proc(str, 3, directions4);
  str = "z";
  int directions5[2][2] = {{0, 5}, {1, 9}};
  proc(str, 2, directions5);
}
