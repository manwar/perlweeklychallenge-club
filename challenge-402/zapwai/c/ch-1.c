#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <ctype.h>
void proc(char *expr) {
  printf("Input: expr = %s\n", expr);
  char *o = malloc(strlen(expr) + 1);
  sprintf(o, "%x", atoi(expr));
  for (int i = 0; o[i] != '\0'; i++) {
    if (o[i] == '1') {
      o[i] = 'I';
    } else if (o[i] == '0') {
      o[i] = 'O';
    } else {
      o[i] = toupper(o[i]);
    }
  }
  printf("Output: %s\n", o);
}

int main() {
  char *expr = "16";
  proc(expr);
  expr = "10";
  proc(expr);
  expr = "2748";
  proc(expr);
  expr = "4098";
  proc(expr);
  expr = "68719476735";
  proc(expr);
}
