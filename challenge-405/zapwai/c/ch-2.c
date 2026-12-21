#include <stdio.h>
#include <string.h>

int summ(int len) {
  return len*(len+1)/2;
}

void proc(char *str) {
  printf("Input: str = %s\n", str);
  int slen = strlen(str);
  int chunks[slen] = {};
  int chunk_len = 0;
  int length = 1;
  char current = str[0];
  for (int i = 0; i < slen - 1; i++) {
    char next = str[i+1];
    if (next == current) {
      length++;
    } else {
      chunks[chunk_len++] = length;
      length = 1;
      current = next;
    }
  }
  chunks[chunk_len++] = length;
  int sum = 0;
  for (int i = 0; i < chunk_len; i++) 
    sum += summ(chunks[i]);
  printf("Output: %d\n", sum);
}

int main() {
  char *str = "zzzz";
  proc(str);
  str = "abcd";
  proc(str);
  str = "xxyyxx";
  proc(str);
  str = "bbbabbb";
  proc(str);
  str = "m";
  proc(str);
}
