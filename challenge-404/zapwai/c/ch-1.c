#include <stdio.h>
#include <string.h>
#include <stdbool.h>

bool is_vowel(char c){
  return strchr("aeiou", c) != NULL;
}

void proc(char *s) {
  printf("Input: str = %s\n", s);
  int slen = strlen(s);
  char o[slen] = {};
  int olen = 0;
  for (int i = 0; i < slen; i++)
    if (!is_vowel(s[i]))
      o[olen++] = s[i];
  o[olen] = '\0';
  printf("Output: %s\n", o);
}

int main() {
  char *str = "algorithm";
  proc(str);
}
